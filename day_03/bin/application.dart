void main() {
  final Set<String> categories = {'Telefon', 'Bilgisayar', 'Aksesuar'};
  final List<Map<String, dynamic>> products = [];

  products.addAll([
    {'id': 1, 'name': 'iphone', 'category': categories.first, 'price': 50000},
    {'id': 2, 'name': 'Samsung', 'category': categories.first, 'price': 20000},
    {
      'id': 3,
      'name': 'Macbook',
      'category': categories.elementAt(1),
      'price': 45000,
    },
    {'id': 4, 'name': 'airpods', 'category': categories.last, 'price': 14000},
  ]);

  print('products : $products');

  var price = products.where((item) => item['price'] > 30000);
  print('price > 30k : $price');

  var names = products.map((item) => item['name']).toList();
  print('names : $names');

  var any = products.any((item) => item['price'] > 70000);
  print('any : $any');

  var first = products.firstWhere(
    (item) => item['price'] > 40000,
    orElse: () => {},
  );
  print('first : $first');

  List<Map<String, dynamic>> newProducs = []
    ..add({
      'id': 5,
      'name': 'mouse',
      'category': categories.last,
      'price': 1500,
    })
    ..add({
      'id': 6,
      'name': 'iphone',
      'category': categories.last,
      'price': 2000,
    });
  print('newProducs : $newProducs');

  List<Map<String, dynamic>> combinedProducts = [...products, ...newProducs];
  print('combinedProducts : $combinedProducts');
}
