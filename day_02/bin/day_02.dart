import 'package:day_02/day_02.dart' as day_02;

void main(List<String> arguments) {
  // default constructor
  User user = User();

  // named parametreli constructor kullanım
  // User user = User(name: "Serhat", age: 29);

  // parametreli constructor
  Human human = Human('serhat', 29);

  Person person = Person('serhat', 29);
  Person person1 = Person.guest();
  Person person2 = Person.from({'name': 'Serhat', 'age': 29});

  BankAccount account = BankAccount();
  print(account._balance);
  account.balance = 100;
  print(account.balance);

  account.deposit(1000);
  account.withdraw(300);
  print(account.balance);
}

class User {
  String name = 'serhat';
  int age = 29;

  void introduce() {
    print('selam');
  }

  void celebrate() {
    age++;
  }

  // named parametre ile constructor
  // User({required this.name, required this.age});
}

class Human {
  String name;
  int age;

  // initializer list
  Human(String name, int age) : name = name, age = age;
}

class Person {
  String name;
  int age;
  bool isGuest;

  // syntatic sugar this
  Person(this.name, this.age) : isGuest = false;

  // Dart'ta bir class içerisinde birden fazla constructor tanımlayabiliriz.
  // Bunlara farklı isimler vererek farklı nesne oluşturma senaryoları sağlayabiliriz.
  // named constructor
  // misafir kullanıcı oluştur
  Person.guest() : name = 'Guest', age = 0, isGuest = true;

  // map üzerinden kullanıcı oluştur
  Person.from(Map<String, dynamic> data)
    : name = data['name'],
      age = data['age'],
      isGuest = false;
}

// Bir değişkenin veya metodun başına _ koyarak onu library-private yaparız.
class BankAccount {
  // private, library seviyesinde erişim.
  // farklı library (iki farklı dosya, import durumu) durumunda `account._balance` değerine ulaşılamaz.
  double _balance = 0;

  double get balance => _balance;

  set balance(double amount) {
    _balance = amount;
  }

  // Her durumda getter/setter kullanmak zorunda değiliz.
  // Banka hesabı örneğinde para yatırma ve çekme işlemlerini method olarak tanımlamak daha anlamlıdır.
  void deposit(double amount) {
    if (amount <= 0) return;

    _balance += amount;
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) {
      return false;
    }

    _balance -= amount;
    return true;
  }
}
