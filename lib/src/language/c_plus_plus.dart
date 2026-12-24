import '../../../patterns.dart';
import '../../../rules.dart';
import '../category.dart';
import '../language.dart';

Language makeCPlusPlusLanguage() {
  var language = Language();

  language.float('f?');
  language.hexInteger();
  language.integer('[Lu]?');

  language.include('whitespace');

  // ALL_CAPS preprocessor macro use.
  language.regExp(allCaps, Category.preprocessor);

  // Capitalized type name.
  language.regExp(capsIdentifier, Category.typeName);

  // TODO: Make false and true a different category?
  language.keywords(
    Category.keyword,
    'alignas alignof and and_eq asm atomic_cancel atomic_commit '
    'atomic_noexcept auto bitand bitor bool break case catch class compl '
    'concept const consteval constexpr constinit const_cast continue '
    'co_await co_return co_yield decltype default delete do dynamic_cast '
    'else enum explicit export extern false for friend goto if inline '
    'mutable namespace new noexcept not not_eq nullptr operator or or_eq '
    'private protected public reflexpr register reinterpret_cast requires '
    'return sizeof static static_assert static_cast struct switch '
    'synchronized template this thread_local throw true try typedef typeid '
    'typename union using virtual volatile while xor xor_eq',
  );
  language.keywords(
    Category.typeName,
    'char char8_t char16_t char32_t double float int long short signed '
    'unsigned void wchar_t',
  );

  // Heuristic: An identifier followed by "<" is probably a generic type.
  language
      .capture('($identifier)(<)', [Category.typeName, Category.operator])
      .push('generic');

  language.regExp(identifier, Category.identifier);

  // TODO: Multi-character escapes?
  language.regExp(r"'\\?.'", Category.character);

  language.doubleQuotedString();

  language.cPreprocessor();
  language.cStyleComments();

  language.regExp(r'[{}()[\].,;:]', Category.punctuation);
  language.regExp(r'[!*/&%~+=<>|-]', Category.operator);

  // Generic type.
  language.ruleSet('generic', () {
    // Nested generic.
    language
        .capture('($identifier)(<)', [Category.typeName, Category.operator])
        .push('generic');

    language.regExp('>', Category.operator).pop();
    language.regExp(identifier, Category.typeName);
    language.regExp(r'[,\[\]]', Category.punctuation);
    language.include('whitespace');
  });

  language.ruleSet('space', () {
    language.regExp(r'[\s\n\t]', Category.whitespace);
  });

  language.ruleSet('whitespace', () {
    language.include('comment');
    language.include('space');
  });

  return language;
}
