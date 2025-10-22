import 'package:flutter_test/flutter_test.dart';
import 'package:linfyx/models/character_stats.dart';

void main() {
  group('CharacterStats', () {
    test('default values are correct', () {
      final stats = CharacterStats(userId: 'test_user');
      expect(stats.health, 100);
      expect(stats.gold, 0);
      expect(stats.xp, 0);
      expect(stats.level, 1);
    });
  });
}
