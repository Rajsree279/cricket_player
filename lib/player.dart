class Player {
  int? id;
  String name;
  String role;
  int age;

  Player({
    this.id,
    required this.name,
    required this.role,
    required this.age,
  });

  // Convert Player to Map<String, dynamic> for DB operations
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'role': role,
      'age': age,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Create Player from a Map<String, dynamic> (DB query result)
  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'] as int?,
      name: map['name'] as String,
      role: map['role'] as String,
      age: map['age'] as int,
    );
  }

  // Copy method with optional new id
  Player copy({int? id}) => Player(
    id: id ?? this.id,
    name: name,
    role: role,
    age: age,
  );
}
