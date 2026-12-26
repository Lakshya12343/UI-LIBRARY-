import 'package:flutter_test/flutter_test.dart';
import 'package:ui_library/components.dart';
import 'package:ui_library/search.dart';

List<String> names(String query) =>
    [for (final c in searchComponents(query, components)) c.name];

void main() {
  test('a sentence finds the matching component', () {
    expect(names('something to send a message'), ['Input card']);
  });

  test('tags and plurals match', () {
    expect(names('toggles'), ['Filter chip']);
  });

  test('a name match ranks first', () {
    expect(names('button'), ['Pill button', 'Input card']);
  });

  test('animations can be found', () {
    expect(names('loading'), ['Thinking asterisk']);
  });

  test('an empty query lists everything', () {
    expect(names('  '), [
      'Pill button',
      'Input card',
      'Filter chip',
      'Thinking asterisk',
      'Fade-up entrance',
      'Press scale',
    ]);
  });

  test('unknown words match nothing', () {
    expect(names('zzz'), isEmpty);
  });
}
