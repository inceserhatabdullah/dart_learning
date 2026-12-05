import 'package:day_08/day_08.dart' as day_08;

void main(List<String> arguments) {
  print('Hello world: ${day_08.calculate()}!');
  OrderStatus status = OrderStatus.pending;

  print('enums: ${OrderStatus.values}');
  print('status.name: ${status.name}');

  final result = isStatusCompleted(status);
  print('is_status_completed: $result');

  print('is_order_completed: ${status.isCompleted}');

  print('final status: ${status.displayName}');

  final orderService = OrderService('ORD-101');
  orderService.createOrder();

  final summary = getOrderSummary();
  print('order: ${summary.$1} / ${summary.$2}');

  final sumry = getSummaryForOrder();
  print('order: ${sumry.orderId} / ${sumry.total}');

  // record pattern, değerleri ayrıştırabilir (destructuring)
  final (orderId, total) = getOrderSummary();
  print('order: $orderId / $total');
}

enum OrderStatus { pending, processing, shipped, delivered, cancelled }

bool isStatusCompleted(OrderStatus status) {
  return status == OrderStatus.delivered;
}

// Extension, mevcut bir tipe kaynak kodunu değiştirmeden yeni metotlar ve getter'lar eklememizi sağlar.
extension OrderStatusExtension on OrderStatus {
  bool get isCompleted => this == OrderStatus.delivered;

  // bool get isCompleted {
  //   return this == OrderStatus.delivered;
  // }

  String get displayName {
    switch (this) {
      case OrderStatus.pending:
        return "Beklemede";

      case OrderStatus.processing:
        return "Hazırlanıyor";

      case OrderStatus.shipped:
        return "Kargoda";

      case OrderStatus.delivered:
        return "Teslim edildi";

      case OrderStatus.cancelled:
        return "İptal edildi";
    }
  }
}

// Mixin, farklı class arasında ortak davranışları tekrar kullanılabilir şekilde paylaşmaya yarar
mixin Logger {
  void log(String message) {
    print('[LOG]: $message');
  }
}

class OrderService with Logger, Validator {
  final String orderId;
  OrderService(this.orderId);

  void createOrder() {
    log('Order creation started');

    if (!isValid(orderId)) {
      log('Invalid order ID');
      return;
    }

    log('Order ID: $orderId');
    log(DateTime.now().toString());
    log('Order created');
  }
}

// mixin 'on' kullanımı: Bazı mixin'lerin yalnızca belirli bir class ailesinde kullanılmasını isteyebiliriz.
// Burada on Animal dedik. Bunun anlamı: Swimmer mixin'i yalnızca Animal olan veya Animal sınıfından türeyen class'lara uygulanabilir.
// Böylece mixin içerisinden Animal metodlarına erişebiliriz.
class Animal {
  void breathe() {
    print('Breathing');
  }
}

mixin Swimmer on Animal {
  void swim() {
    breathe();
    print('swimming');
  }
}

mixin Validator {
  bool isValid(String? orderId) {
    return orderId != null && orderId.trim().isNotEmpty;
  }
}

// records immutable, named ve positional alan destekler.
// iki record, alanların ismi, tipi ve değeri eşleşiyorsa eşit kabul edilir
// final a = (name: 'Serhat', age: 25);
// final b = (name: 'Serhat', age: 25);
// print(a == b); // true
(String, double) getOrderSummary() {
  return ('ORD-101', 250.3);
}

// named record
({String orderId, double total}) getSummaryForOrder() {
  return (orderId: 'ord-101', total: 230.3);
}

// guard kullanımı, relational patterns
void checkPrice(double price) {
  final (status, total) = getOrderData();

  switch ((status, total)) {
    case (OrderStatus.delivered, > 330):
      print('yüksek tutarlı teslim edilmiş sipariş');
    case (OrderStatus.pending, _):
      print('Bekleyen sipariş');
    case (_, _):
      print('diğer sipariş');
  }
}

(OrderStatus, double) getOrderData() {
  return (OrderStatus.delivered, 350.5);
}
