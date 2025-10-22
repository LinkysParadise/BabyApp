class CharacterStats {
  final String userId;
  int health;
  int gold;
  int xp;
  int level;

  CharacterStats({
    required this.userId,
    this.health = 100,
    this.gold = 0,
    this.xp = 0,
    this.level = 1,
  });
}
