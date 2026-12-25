import 'package:cv_portfolio/data.dart' as data;
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every project has a title and details', () {
    for (final p in data.projects) {
      expect(p.title, isNotEmpty);
      expect(p.points, isNotEmpty);
    }
  });
}
