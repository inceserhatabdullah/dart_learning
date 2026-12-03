// Bir değişkeni tanımlarken hemen değer vermek istemiyorsan ama kullanılmadan önce değer alacağını biliyorsan late kullanabilirsin.
late String value;

void main() {
  value = 'value';
  print(value);

  // variableExamples();
  // collectionExamples();
  // conversionExamples();
  // stringExamples();
  // dateExamples();
  // operatorExamples();
  // controlFlowExamples();
  // functionExamples();
  nullSafetyExample();
}

// 1. Değişkenler ve tipler
void variableExamples() {
  // Açık tip tanımlama
  int age = 29;
  age = 30;

  // var: Tipi ilk değerden çıkarılır.
  // Tip sonradan değiştirilemez.
  var height = 185;
  height = 180;

  // dynamic: Farklı tipte değerler atanabilir.
  // Mümkün olduğunca kullanmaktan kaçın.
  dynamic value = false;
  value = 'Dart';
  value = 1.5;

  // final: Bir kez değer atanır.
  // Değer runtime sırasında belirlenebilir.
  final String name = 'serhat';
  final currentTime = DateTime.now();

  // const: Değer compile-time'da bilinmelidir.
  const double pi = 3.14;

  // num: Hem int hem double değer tutabilir.
  num number = 3;
  number = 3.15;

  // String interpolation
  String firstName = 'serhat';
  String lastName = 'ince';

  print('$firstName $lastName');
  print('Next number: ${number + 1}');
}

// 2. List, Set ve Map
void collectionExamples() {
  // List: Sıralı, tekrar eden değerlere izin verir.
  List<num> numbers = [1, 0.6, 5];
  numbers.add(-1);

  print(numbers);
  print(numbers[0]);

  // Set: Tekrarlanan değerleri tutmaz.
  Set<int> uniqueNumbers = {1, 0, 0, 0};
  print(uniqueNumbers);

  // Map: Key-value (anahtar-değer) yapısı.
  Map<String, Object> user = {'name': 'serhat', 'age': 29, 'isActive': false};

  print(user['name']);

  // Yeni key-value ekleme
  user['email'] = 'email@example.com';

  print(user);

  // final liste: Yeni bir liste atanamaz,
  // fakat mevcut listenin içeriği değiştirilebilir.
  final numbers2 = [1, 2, 3];
  numbers2.add(4);

  // numbers2 = [0, 1]; // Hata: Yeniden atama yapılamaz.

  // const liste: İçeriği de değiştirilemez.
  const numbers3 = [1, 2];

  // numbers3.add(0); // Runtime'da UnsupportedError oluşur.
}

// 3. Tip dönüşümleri
void conversionExamples() {
  String text = '10';

  // String -> int
  int integer = int.parse(text);

  // String -> double
  double decimal = double.parse('0.1');

  // int -> String
  String integerText = integer.toString();

  // double -> int
  int decimalAsInteger = decimal.toInt();

  print(integer);
  print(decimal);
  print(integerText);
  print(decimalAsInteger);
}

// 4. String metotları ve özellikleri
void stringExamples() {
  String text = 'Dart programming';

  // Özellikler (getters)
  print(text.isEmpty);
  print(text.isNotEmpty);
  print(text.length);

  // Büyük / küçük harf
  print(text.toUpperCase());
  print(text.toLowerCase());

  // Arama
  print(text.contains('Dart'));
  print(text.startsWith('D'));
  print(text.endsWith('ing'));

  // Değiştirme
  print(text.replaceAll('Dart', 'Flutter'));

  // Belirli aralıktaki karakterleri alma
  print(text.substring(0, 4));

  // String'i List'e dönüştürme
  List<String> words = text.split(' ');

  print(words);
}

// 5. Tarih ve zaman
void dateExamples() {
  // Runtime'da mevcut zamanı alır.
  final currentTime = DateTime.now();

  // UTC zamanını alır.
  final utcTime = DateTime.timestamp();

  print(currentTime);
  print(utcTime);

  // const currentTime = DateTime.now(); // Hatalı:
  // DateTime.now() compile-time sabiti değildir.
}

// operators
void operatorExamples() {
  int a = 10;
  int b = 3;

  // tam sayı bölmesi '3'
  print(a ~/ b);
}

void controlFlowExamples() {
  int age = 1;

  // if koşul mutlaka bool olmalı. if (1) {} hata
  if (age > 2) {
  } else if (age < 2) {
  } else {}

  // her case otomatik olarak sona erer, break yazmak gerekmez. Birden fazla değer aynı case altında yazılabilir
  switch (age) {
    case 1:
      print('1');
    case 2:
    case 3:
    case 4:
      print('2');
    default:
      print('default');
  }

  List<String> chars = ['a', 'b', 'c'];

  for (String char in chars) {
    if (char == 's') {
      break;
    }

    if (char == 'a') {
      continue;
    }
  }

  // Örneğin break ve continue ifadelerini doğrudan forEach callback'inin içinden kullanamazsın.
  // dart foreach kullanmaktan kaçınıyor.
  for (var number in chars) {
    print('number: $number');
  }

  // list, set veya map oluştururken for kullanabilirsin.

  List<String> append = [for (var char in chars) '$char append'];
  print('$append');

  var mapAppend = chars.map((char) => '$char append').toList();
  print('$mapAppend');
}

void functionExamples() {
  // anoynmus functiion
  String name(String param) {
    return param;
  }

  // arrow function
  int square(int n) => n * n;

  // Optional positional	([String? name])	İsteğe bağlı, sıralı
  // Required named	({required String name})	İsimle gönderilir, zorunlu
  // Optional named	({String name = 'Guest'})	İsimle gönderilir, varsayılan değerli
  greet({String? lastname, required String name, int age = 29}) {
    return {name, age, lastname};
  }

  var nameResult = name('serhat');
  print('result: $nameResult');

  var squareResult = square(3);
  print('result: $squareResult');

  var greetResult = greet(name: 'serhat');
  print('result: $greetResult');

  // higher order function, bir fonksiyonun başka fonksiyonu parametre olarak alması  ve fonksiyon döndürmesi
  int calculate(int a, int b, int Function(int, int) operation) {
    return operation(a, b);
  }

  Set<String?> hello(String first, [String? last]) {
    return {first, last};
  }

  var helloResult1 = hello('serhat');
  var helloResult2 = hello('serhat', 'ince');
  print('result: $helloResult1');
  print('result: $helloResult2');

  var calculateResult = calculate(10, 4, (a, b) => a + b);
  print('result: $calculateResult');

  // async functions
  Future<String> getUser() async {
    await Future.delayed(Duration(seconds: 1));
    return 'Serhat';
  }

  // Stream üzerinden asenkron dolaşmak için kullanılır.
  Stream<int> getNumbers() async* {
    for (int i = 1; i < 5; i++) {
      yield i;
    }
  }

  Future<void> mainNumbers() async {
    await for (final number in getNumbers()) {
      print('number: $number');
    }
  }

  mainNumbers();
}

void nullSafetyExample() {
  var name = 'Serhat';
  // Hata: name = null;

  String? surname = 'ince';
  surname = null;
  print('len: ${name.length}');
  print('len: ${surname?.length}');

  // değer null ise değer ata
  String displayName = surname ?? 'ince';
  String? email;

  // (!.length) eğer değer null ise run time'da hata verir
  print('len: ${email?.length}');

  // ??= null ise atama yapar, değil ise mevcut değeri korur.
  String? username;
  username ??= 'email';
}
