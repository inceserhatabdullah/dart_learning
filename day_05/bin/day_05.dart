import 'package:day_05/day_05.dart' as day_05;

void main(List<String> arguments) {
  print('Hello world: ${day_05.calculate()}!');

  FileLogger f = FileLogger();
  f.log('selam');

  // polymorphism: aynı interface veya üst class üzerinden farklı nesnelerin farklı davranışlar gösterebilmesidir
  // değişken Human ama nesne Man/Woman, Runtime Polymorphism deniliyor
  Human man = Man();
  Human woman = Woman();
  man.walk();
  woman.walk();
}

class Animal {
  String name;

  Animal(this.name);

  void eat() {
    print('$name is eating');
  }
}

class Dog extends Animal {
  Dog(super.name);

  // aynı amaca hizmet eder.
  // Dog(String name) : super(name);

  void bark() {
    print('$name is barking');
  }

  // kalıtım olarak aldığım method içeriği değiştirmek istersem
  @override
  void eat() {
    // super.eat();
    print('override eat');
  }
}

// Abstract class üzerinden doğrudan nesne oluşturamazsın.
// Abstract class hem ortak field ve metotları barındırabilir hem de alt class'lara gerçekleştirmeleri gereken metotları zorunlu kılabilir.
abstract class Human {
  void walk();
}

class Man extends Human {
  // abstract class içerisindeki içi boş method'lar override edilir.
  @override
  void walk() {
    // TODO: implement walk
    print("man walking");
  }
}

class Woman extends Human {
  @override
  void walk() {
    // TODO: implement walk
    print('woman walking');
  }
}

// interface keyword'ü bulunmaz. Bir class'ı interface olarak kullanmak için implements kullanılır
class Logger {
  void log(String message) {
    print(message);
  }
}

class FileLogger implements Logger {
  // extends kullansaydık Logger içerisindeki metotları miras alabilirdik.
  // Ancak implements kullandığımızda metotların implementasyonlarını miras almayız. Sözleşmedeki tüm instance üyelerini kendimiz uygulamak zorundayız.
  @override
  void log(String message) {
    print('writing to file: $message');
  }
}

/*
// Yeni bir Animal alt sınıfı eklediğimizde makeAnimalsSound() metodunu değiştirmemiz gerekmez.

void makeAnimalsSound(List<Animal> animals) {
  for (var animal in animals) {
    animal.makeSound();
  }
}

void main() {
  List<Animal> animals = [
    Dog(),
    Cat(),
  ];

  makeAnimalsSound(animals);
}
*/
