import '../../../rules.dart';
import '../../chromatophore.dart';

Language makeLispLanguage() {
  var language = Language();

  language.integer();
  language.float();

  language.regExp(r';.*', Category.lineComment);

  language.regExp(r'[\s\n\t]', Category.whitespace);

  language.regExp(r'[{}()[\]]', Category.punctuation);
  language.regExp(r'[a-zA-Z0-9_.!*/&%~+=<>|-]', Category.identifier);

  language.doubleQuotedString();

  return language;
}
