import 'dart:io';

void main() {
  final information = getInformation();
  print('Girdi sonucu: $information');

  var foundUser = findUser(1, information);
  print('Arama sonucu (id = 1): $foundUser');

  removeUser(1, information);
  print('Silme sonucu (id = 1): $information');
}

List<Map<String, dynamic>> getInformation() {
  final List<Map<String, dynamic>> users = [];

  for (int i = 0; i < 3; i++) {
    String? username;
    int? age;

    while (username == null || username.trim().isEmpty) {
      stdout.write('username: ');
      username = stdin.readLineSync();
    }

    while (age == null || age <= 0) {
      stdout.write('age: ');
      String? input = stdin.readLineSync();
      age = int.tryParse(input ?? '');
    }

    users.add({'id': i, 'name': username, 'age': age});
  }

  return users;
}

Map<String, dynamic>? findUser(int id, List<Map<String, dynamic>> users) {
  for (final user in users) {
    if (user['id'] == id) {
      return user;
    }
  }

  return null;
}

void removeUser(int id, List<Map<String, dynamic>> users) {
  users.removeWhere((user) => user['id'] == id);
}
