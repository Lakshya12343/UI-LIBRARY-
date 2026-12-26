import 'components.dart';

const _fillerWords = {
  'a', 'an', 'and', 'can', 'component', 'do', 'find', 'for', 'how', 'i', 'in',
  'is', 'it', 'me', 'my', 'need', 'of', 'on', 'one', 'or', 'show', 'some',
  'something', 'that', 'the', 'to', 'want', 'with',
};

List<String> _words(String text) => text
    .toLowerCase()
    .split(RegExp('[^a-z0-9]+'))
    .where((word) => word.isNotEmpty)
    .toList();

int _score(Component component, String word) {
  bool has(String text) => _words(text).any((w) => w.startsWith(word));
  if (component.name.toLowerCase().contains(word)) return 8;
  if (component.tags.any(has)) return 5;
  if (has(component.description)) return 2;
  if (component.tips.any(has)) return 1;
  return 0;
}

/// Returns the components that match [query], best match first.
List<Component> searchComponents(String query, List<Component> all) {
  final words = [
    for (final w in _words(query))
      if (!_fillerWords.contains(w))
        // Treat a simple plural like its singular.
        w.length > 3 && w.endsWith('s') ? w.substring(0, w.length - 1) : w,
  ];
  if (words.isEmpty) return all;

  final results = <({Component component, int hits, int score, int order})>[];
  for (final (order, component) in all.indexed) {
    final scores = [for (final word in words) _score(component, word)];
    final hits = scores.where((s) => s > 0).length;
    if (hits == 0) continue;
    final score = scores.fold(0, (sum, s) => sum + s);
    results.add(
        (component: component, hits: hits, score: score, order: order));
  }
  results.sort((x, y) {
    if (x.hits != y.hits) return y.hits - x.hits;
    if (x.score != y.score) return y.score - x.score;
    return x.order - y.order;
  });
  return [for (final r in results) r.component];
}
