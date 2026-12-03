import 'dart:async';

import 'package:day_06/day_06.dart' as day_06;

Future<void> main(List<String> arguments) async {
  print('Hello world: ${day_06.calculate()}!');
  print('istek basladi');

  var user = await fetchUser();

  print(user);

  print('istek tamamlandı.');

  // Üç işlem birbirini beklemeden başlar. Future.wait hepsi tamamlanınca sonuçları liste halinde verir.
  final result = await Future.wait([
    fetchUser(),
    // ...
  ]);

  await for (final number in countNumbers()) {
    print(number);
  }

  final controller = StreamController<int>();

  // stream controller tek bir dinleyici izin verir
  controller.stream.listen(
    (value) {
      print('gelen veri: $value');
    },
    onError: (error) {
      print('error: $error');
    },
    onDone: () {
      print('akış tamamlandı');
    },
  );

  controller.add(10);
  controller.add(30);
  controller.add(100);
  await controller.close();
}

Future<String> fetchUser() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Serhat';
}

// Future tek bir sonuç üretir. Stream ise zaman içinde birden fazla sonuç üretebilir.
Stream<int> countNumbers() async* {
  for (int i = 1; i < 5; i++) {
    await Future.delayed(Duration(seconds: 1));
    // yield: Stream'e yeni bir değer gönderir.
    yield i;
  }
}
