void main(List<String> arguments) {
  spreadOperator();
}

void liste() {
  var a = [1, 2, 3];
  // değiştirilemez
  var b = List.unmodifiable([1, 3]);
}

void set() {
  // set içerisindeki 2. serhat elenir,  2 eleman bulunur.
  // index bulunmaz
  /*
   Set içerisinde özel sınıflardan oluşturulmuş nesneler sakladığında eşitlik kontrolü devreye girer.
   Dart, özel nesnelerde varsayılan olarak nesne kimliğini esas alır.
   Yani içerikleri aynı olan iki farklı nesne otomatik olarak aynı kabul edilmez.
   */
  Set<String> names = {'serhat', 'ferhat', 'serhat'};

  // zaten var eklenmez
  names.add('serhat');
  print('names $names');

  print(names.contains('ferhat')); // true döndürür

  // list to set
  List<int> nums = [4, 5, 6, 0, 6, 4, 0];
  Set<int> uniqueNums = nums.toSet();
}

void map() {
  Map<String, dynamic> user = {'id': 1, 'name': 'serhat', 'age': 29};
  // olmayan bir anahtar erişiminde null döner
  print(user['name']);

  // key yok ise yeni key ve value eklenir.
  user['email'] = 'email';
  // var olan key değeri güncellenir
  user['age'] = 30;
  user.remove('email');

  print(user.keys);
  print(user.values);
  print(user.length);

  // forEach() yeni bir koleksiyon oluşturmaz. İşlem yapar.
  user.forEach((name, value) {
    print('$name : $value');
  });
}

void collection() {
  List<int> numbers = [1, 2, 3];
  // koleksiyondaki her elemanı dönüştürür ,yeni bir iterable üretir
  var doubled = numbers.map((number) => number * 2);

  print('doubled: $doubled');

  // iterable to list: toList()
  var doubledList = doubled.toList();
  print('doubledList: $doubledList');

  // filter
  var filtered = doubled.where((number) => number < 5);
  print('filtered: $filtered');

  // belirli koşul sağlayan ilk eleman, Eşleşen eleman bulunamazsa StateError oluşur, önlemek için orElse() kullanılır.
  var first = filtered.firstWhere((number) => number > 10, orElse: () => 0);
  print('first: $first');

  // en az bir koşul sağlanıyor mu test eder, bool döner
  bool anyResult = filtered.any((number) => number > 10);
  print('anyResult: $anyResult');

  // bütün elemanlar koşulu sağlıyor mu diye kontrol eder, bool döner
  bool everyResult = filtered.every((number) => number > 0);
  print('everyResult: $everyResult');

  // koleksiyondaki tüm elemanları tek bir değere indirger.
  var total = filtered.reduce((a, b) => a + b);
  print('total: $total');

  // liste boş olma ihtimali var ise fold() daha uygun.
  // 100 başlangıç değeridir. boş koleksiyonda başlangıç değeri döndürür.
  var totalFold = filtered.fold(100, (sum, number) => sum + number);
  print('totalFold: $totalFold');
}

void cascade() {
  // Cascade Notation, Dart'ta aynı nesne üzerinde birden fazla işlem yapmamızı sağlayan bir sözdizimidir.
  // Temel amacı, aynı nesneye tekrar tekrar referans vermek zorunda kalmamaktır.
  List<String> names = []
    ..add('serhat')
    ..add('ferhat')
    ..add('pınar');

  var result = names
    ..add('serhat')
    ..add('ferhat')
    ..add('pınar');

  print('result: $result');

  var casd = Cascade()
    ..name = 'Serhat'
    ..id = 1;

  // .. orijinal nesne üzerind işlem yapar
}

class Cascade {
  int id = 0;
  String name = '';
}

void spreadOperator() {
  List<int> first = [1, 2], second = [3, 4];
  List<int> combined = [...first, ...second];

  print('combined: $combined');

  bool isAdmin = true;

  List<String> permissions = ['read', 'write', if (isAdmin) 'delete'];
  print('permissions: $permissions');

  List<int> doubled = [for (var number in combined) number * 2];
  print('doubled: $doubled');

  List<int>? coll;
  // null aware spread
  List<int> result = [...?coll];
  print('result: $result');
  
}
