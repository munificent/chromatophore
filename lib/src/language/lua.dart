import '../../../patterns.dart';
import '../../../rules.dart';
import '../category.dart';
import '../language.dart';

Language makeLuaLanguage() {
  var language = Language();

  // TODO: Comments, reserved words, operators, etc.

  language.float();
  language.hexInteger();
  language.integer();

  language.regExp(identifier, Category.identifier);

  language.regExp(r'[\s\n\t]', Category.whitespace);

  language.doubleQuotedString();

  return language;
}
