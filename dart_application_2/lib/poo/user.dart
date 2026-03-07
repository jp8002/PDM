class User {
  int? _id;
  String? _username;
  String? _password;

  String? get Username => _username;
  void set userName(String? pUsername) {
    if (pUsername == null || pUsername.isEmpty) {
      throw Exception('Username não pode ser nulo ou vazio');
    }

    _username = pUsername;
  }

  int? get id => _id;
  set id(id) => _id = id;

  String? get password => _password;
  set Password(password) => _password = password;

  //contrutor de classe
  User({required id, required username, required password})
    : _id = id,
      _username = username,
      _password = password;

  User.anonimo() {
    _id = DateTime.now().millisecondsSinceEpoch;
    _username = 'anonimo';
    _password = 'anonimo';
  }

  String get obscurePassword => "*" * password!.length;

  @override
  String toString() {
    return 'User(id: $_id, username: $_username, password: $obscurePassword)';
  }

  // TODO: Herança

  // TODO: Mixins

  // TODO: Extensions

  //TODO: Interfaces.

  // TODO; Dart 3 features
}

main() {
  final user = User(id: 42, username: 'john_doe', password: 'password123');

  print(user);
}
