void main(List<String> arguments) {
  exception();

  try {
    _rethrow();
  } catch (e) {
    print('üst katmanda yakalandı: $e');
  }
}

void exception() {
  try {
    int result = 10 ~/ 0;
    print('$result');
  } catch (e, stackTrace) {
    print('Exception: $e');
    // stackTrace hangi çağrı zinciri üzerinde oluştuğunu görmek için
    print(stackTrace);
  }

  print('exception devam ediyor ,program kapanmadı');

  // 'on' belirli exception türü yakalamak için

  try {
    int number = int.parse('abc');
  } on FormatException catch (e) {
    print('$e');
  }

  // finally hata var ya da yok kod sonunda çalışsın
  // Genellikle bir işlemin sonunda mutlaka yapılması gereken temizlik (cleanup) işlemlerinde kullanılır.
  try {
    int result = 10 ~/ 0;
  } catch (e) {
    print('Error: $e');
  } finally {
    print('işlem tamamlandı');
  }

  final amount = 100, balance = 0.14;

  try {
    if (amount > balance) {
      throw InSufficientBalanceException('Yetersiz bakiye');
    }
  } catch (e) {
    print(e);
  }

  print('para çekildi');

  // rethrow, yakaladığımız bir exception'ı tekrar fırlatmamızı sağlar.
}

void _rethrow() {
  try {
    int number = int.parse('abc');
  } catch (e) {
    print(e);
    rethrow;
  }
}

// custom exceptions
// Özel bir davranışa ihtiyacın yoksa implements Exception yeterlidir.
// extends Exception ise üst sınıfın davranışlarını devralmak istediğinde tercih edilebilir.
class InSufficientBalanceException implements Exception {
  final String message;

  InSufficientBalanceException(this.message);

  @override
  String toString() => message;
}
