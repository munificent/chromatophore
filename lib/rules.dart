import 'chromatophore.dart';
import 'patterns.dart';

/// Extensions for commonly used grammar rules.
extension LanguageRules on Language {
  /// A series of decimal digits with an optional pattern for an allowed suffix
  /// like `L?`.
  void integer([String suffix = '']) {
    regExp('$digits$suffix', Category.number);
  }

  /// A series of decimal digits, `.`, then more decimal digits with an optional
  /// pattern for an allowed suffix like `f?`.
  void float([String suffix = '']) {
    regExp('$digits\\.$digits$suffix', Category.number);
  }

  /// `0x` followed by a series of hexadecimal digits.
  void hexInteger([String suffix = '']) {
    regExp('0x[0-9a-fA-F]+', Category.number);
  }

  /// Defines rules for C-style double-quoted strings and string escapes.
  void doubleQuotedString() {
    regExp(r'"', Category.string).push('double string');

    ruleSet('double string', () {
      regExp('"', Category.string).pop();
      regExp(r'\\.', Category.stringEscape);
      regExp('.', Category.string);
    });
  }

  /// Defines rules for JavaScript-style single-quoted strings and string escapes.
  void singleQuotedString() {
    regExp("'", Category.string).push('single string');

    ruleSet('single string', () {
      regExp("'", Category.string).pop();
      regExp(r'\\.', Category.stringEscape);
      regExp('.', Category.string);
    });
  }

  /// Defines rules for Python-style single-quoted raw string.
  void singleQuotedRawString() {
    regExp("r'", Category.string).push('single raw string');

    ruleSet('single raw string', () {
      regExp("'", Category.string).pop();
      regExp('.', Category.string);
    });
  }

  /// Defines rules for Python-style double-quoted raw string.
  void doubleQuotedRawString() {
    regExp(r'r"', Category.string).push('double raw string');

    ruleSet('double raw string', () {
      regExp('"', Category.string).pop();
      regExp('.', Category.string);
    });
  }

  /// C-style `/* ... */` and `// ...` comments.
  void cStyleComments() {
    cBlockComment();

    ruleSet('comment', () {
      cLineComment();
      include('block comment');
    });

    include('comment');
  }

  /// A C-style block comment that starts with `/*` and ends with `*/`.
  void cBlockComment() {
    ruleSet('block comment', () {
      verbatim(r'/*', Category.blockComment).push('in block comment');
    });

    ruleSet('in block comment', () {
      verbatim(r'*/', Category.blockComment).pop();
      regExp(r'.', Category.blockComment);
      verbatim('\n', Category.blockComment);
    });
  }

  /// A C-style line comment that starts with `//`.
  void cLineComment() {
    regExp(r'//.*', Category.lineComment);
  }

  void cPreprocessor() {
    regExp('#', Category.preprocessor).push('preprocessor');

    ruleSet('preprocessor', () {
      regExp(r'//.*', Category.lineComment).pop();
      include('block comment');
      // A trailing `\` continues the directive on the next line.
      verbatim('\\\n', Category.preprocessor);
      regExp('.', Category.preprocessor);
      verbatim('\n', Category.text).pop();
    });
  }
}
