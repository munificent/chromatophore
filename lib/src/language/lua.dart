import '../category.dart';
import '../language.dart';
import 'shared.dart';

Language makeLuaLanguage() {
  var language = Language();

  // TODO: Comments, reserved words, operators, etc.

  language.regExp(r'[0-9]+\.[0-9]+f?', Category.number);
  language.regExp(r'0x[0-9a-fA-F]+', Category.number);
  language.regExp(r'[0-9]+', Category.number);

  language.regExp(identifier, Category.identifier);

  language.regExp(r'[\s\n\t]', Category.whitespace);

  doubleQuotedString(language);

  return language;
}
