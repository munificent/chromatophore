import '../../../patterns.dart';
import '../../rules.dart';
import '../category.dart';
import '../language.dart';

Language makeFortranLanguage() {
  // TODO: This is just a bare-bones sketch.
  var language = Language();

  language.integer();

  language.regExp(r'[{}()[\].,;]', Category.punctuation);
  language.regExp(r'[!*/&%~+=<>|-]', Category.operator);

  language.keywords(Category.keyword, 'do end for print');

  language.regExp(identifier, Category.identifier);

  language.regExp(r'[\s\n\t]', Category.whitespace);

  return language;
}
