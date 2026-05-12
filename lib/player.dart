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

  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'] as int?,
      name: map['name'] as String,
      role: map['role'] as String,
      age: map['age'] as int,
    );
  }

  Player copy({int? id}) => Player(
    id: id ?? this.id,
    name: name,
    role: role,
    age: age,
  );
}
