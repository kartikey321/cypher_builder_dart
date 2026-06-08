import 'package:cypher_builder/src/utils/escape.dart';
import 'package:test/test.dart';

void main() {
  group('escape utilities', () {
    group('escapeVariable', () {
      test('plain identifier is unchanged', () {
        expect(escapeVariable('myVar'), 'myVar');
      });

      test('identifier with numbers is unchanged', () {
        expect(escapeVariable('var0'), 'var0');
      });

      test('identifier starting with underscore is unchanged', () {
        expect(escapeVariable('_private'), '_private');
      });

      test('identifier with spaces is backtick-escaped', () {
        expect(escapeVariable('my var'), '`my var`');
      });

      test('identifier with hyphen is backtick-escaped', () {
        expect(escapeVariable('my-var'), '`my-var`');
      });

      test('reserved word "in" is escaped', () {
        expect(escapeVariable('in'), '`in`');
      });

      test('reserved word "where" is escaped', () {
        expect(escapeVariable('where'), '`where`');
      });

      test('reserved word "is" is escaped', () {
        expect(escapeVariable('is'), '`is`');
      });

      test('reserved word "contains" is escaped', () {
        expect(escapeVariable('contains'), '`contains`');
      });

      test('backtick in name is doubled', () {
        expect(escapeVariable('my`var'), '`my``var`');
      });
    });

    group('escapeLabel', () {
      test('simple label unchanged', () {
        expect(escapeLabel('Movie'), 'Movie');
      });

      test('label with space is backtick-escaped', () {
        expect(escapeLabel('My Label'), '`My Label`');
      });
    });

    group('escapeLiteral', () {
      test('wraps string in single quotes', () {
        expect(escapeLiteral('hello'), "'hello'");
      });

      test('escapes single quotes inside string', () {
        expect(escapeLiteral("it's"), r"'it\'s'");
      });

      test('escapes backslashes', () {
        expect(escapeLiteral(r'C:\path'), r"'C:\\path'");
      });

      test('empty string', () {
        expect(escapeLiteral(''), "''");
      });
    });
  });
}
