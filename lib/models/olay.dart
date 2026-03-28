class Olay {
  final int id;
  final int ay;
  final int gun;
  final String metin;

  Olay({
    required this.id,
    required this.ay,
    required this.gun,
    required this.metin,
  });

  factory Olay.fromMap(Map<String, dynamic> map) {
    return Olay(
      id: map['id'] as int,
      ay: map['ay'] as int,
      gun: map['gun'] as int,
      metin: map['metin'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ay': ay,
      'gun': gun,
      'metin': metin,
    };
  }
}