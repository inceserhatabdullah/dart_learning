import 'package:day_07/day_07.dart' as day_07;

void main(List<String> arguments) {
  print('Hello world: ${day_07.calculate()}!');

  var intBox = Box(12);
  var stringBox = Box('hello');

  print(intBox.value);
  print(stringBox.value);

  int number = getFirst([1, 3]);
  String chars = getFirst(['a', 'b']);

  print(number);
  print(chars);

  final users = Repository([User('serhat'), User('ferhat')]);
  final products = Repository([Product('title'), Product('title2')]);

  User user = users.getByIndex(1);
  Product product = products.getByIndex(0);

  print(user.name);
  print(product.title);

  Greeting greet = sayHello;
  greet('serhat');

  print(calc(3, 2, add));
  print(calc(6, 0, multiply));

  fetchData(
    onSuccess: (data) {
      print('success: $data');
    },
    onError: (message) {
      print('error: $message');
    },
  );
}

// Peki Box hem int, hem String, hem de başka veri tipleriyle çalışabilsin ama tip güvenliğini korusun istiyorsak, generics kullanıyoruz
class Box<T> {
  T value;

  Box(this.value);
}

T getFirst<T>(List<T> items) {
  return items.first;
}

// T tipinin num veya num alt tipi olması gerektiğini belirtir.
T calculate<T extends num>(T value) {
  return value;
}

class User {
  final String name;
  User(this.name);
}

class Product {
  final String title;
  Product(this.title);
}

class Repository<T> {
  final List<T> items;

  Repository(this.items);

  T getByIndex(int index) {
    return items[index];
  }

  List<T> getAll() {
    return List.unmodifiable(items);
  }

  void add(T item) {
    items.add(item);
  }
}

// Typedef: Bir fonksiyon tipini tekrar tekrar yazmak yerine isimlendirebiliriz.
// Greeting artık function type alias
typedef Greeting = void Function(String name);
void sayHello(String name) {
  print('hello $name');
}

// typedef asıl faydasını callback function'larda göreceğiz.
typedef Operation = int Function(int a, int b);

int calc(int a, int b, Operation operation) {
  return operation(a, b);
}

int add(int a, int b) => a + b;
int multiply(int a, int b) => a * b;

typedef SuccessCallback = void Function(String data);
typedef ErrorCallback = void Function(String message);

void fetchData({
  required SuccessCallback onSuccess,
  required ErrorCallback onError,
}) {
  try {
    final data = 'user data';
    onSuccess(data);
  } catch (e) {
    onError(e.toString());
  }
}
