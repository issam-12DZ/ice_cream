class GameProgress {
  final int totalPoints;
  final int level;
  final Map<String, int> fruitCollection; // fruitId -> quantité
  final List<String> unlockedIceCreams;
  final List<String> completedChallenges;
  final DateTime lastPlayed;

  const GameProgress({
    required this.totalPoints,
    required this.level,
    required this.fruitCollection,
    required this.unlockedIceCreams,
    required this.completedChallenges,
    required this.lastPlayed,
  });

  // Progression initiale pour un nouveau joueur
  factory GameProgress.initial() {
    return GameProgress(
      totalPoints: 0,
      level: 1,
      fruitCollection: {},
      unlockedIceCreams: [],
      completedChallenges: [],
      lastPlayed: DateTime.now(),
    );
  }

  // Conversion vers JSON pour la sauvegarde
  Map<String, dynamic> toJson() {
    return {
      'totalPoints': totalPoints,
      'level': level,
      'fruitCollection': fruitCollection,
      'unlockedIceCreams': unlockedIceCreams,
      'completedChallenges': completedChallenges,
      'lastPlayed': lastPlayed.toIso8601String(),
    };
  }

  // Création depuis JSON
  factory GameProgress.fromJson(Map<String, dynamic> json) {
    return GameProgress(
      totalPoints: json['totalPoints'] as int,
      level: json['level'] as int,
      fruitCollection: Map<String, int>.from(json['fruitCollection'] as Map),
      unlockedIceCreams: List<String>.from(json['unlockedIceCreams'] as List),
      completedChallenges: List<String>.from(json['completedChallenges'] as List),
      lastPlayed: DateTime.parse(json['lastPlayed'] as String),
    );
  }

  // Copie avec modifications
  GameProgress copyWith({
    int? totalPoints,
    int? level,
    Map<String, int>? fruitCollection,
    List<String>? unlockedIceCreams,
    List<String>? completedChallenges,
    DateTime? lastPlayed,
  }) {
    return GameProgress(
      totalPoints: totalPoints ?? this.totalPoints,
      level: level ?? this.level,
      fruitCollection: fruitCollection ?? this.fruitCollection,
      unlockedIceCreams: unlockedIceCreams ?? this.unlockedIceCreams,
      completedChallenges: completedChallenges ?? this.completedChallenges,
      lastPlayed: lastPlayed ?? this.lastPlayed,
    );
  }
}