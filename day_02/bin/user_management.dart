import 'dart:convert';

class User {
  final String _name;
  final String _email;
  final int _age;
  final int _id;

  User({
    required String name,
    required String email,
    required int age,
    required this._id,
  }) : _name = name,
       _email = email,
       _age = age;

  String get name => _name;
  String get email => _email;
  int get age => _age;
  int get id => _id;

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, age: $age)';
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'email': email, 'age': age};
  }
}

class UserManagement {
  final List<User> _users = [];
  int _nextId = 1;

  void addUser({
    required String name,
    required String email,
    required int age,
  }) {
    final user = User(age: age, name: name, email: email, id: _nextId++);
    _users.add(user);
  }

  void listUsers() {
    for (final user in _users) {
      print('User: "$user"');
    }
  }

  User? findUserById(int id) {
    for (final user in _users) {
      if (user.id == id) {
        return user;
      }
    }

    return null;
  }

  bool deleteUser(int id) {
    final user = findUserById(id);

    if (user == null) {
      return false;
    }

    return _users.remove(user);
  }

  int get userCount => _users.length;

  List<User> get users => List.unmodifiable(_users);
}

void main() {
  UserManagement userManagement = UserManagement();

  userManagement.addUser(name: 'serhat', email: 'email', age: 29);
  userManagement.addUser(name: 'ferhat', email: 'email1', age: 28);

  userManagement.listUsers();
  print(userManagement.userCount);

  final foundUser = userManagement.findUserById(2);
  print('foundUser: $foundUser"');

  bool userIsRemoved = userManagement.deleteUser(2);
  print('userIsRemoved: $userIsRemoved');

  userManagement.listUsers();
  print(userManagement.userCount);
}
