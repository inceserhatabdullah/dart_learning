import 'dart:async';
import 'dart:convert';
import 'dart:isolate';

// dart kodları tek bir isolate içerisinde çalıştırır.
// isolate; kendi belleğine sahip, kendi event loop'a sahip, micro-task ve event-queue sahiptir.
// diğer isolate'lerden bağımsız çalışır.
// Önemli ayrım: Isolate kullanmak, yalnızca asenkron işlem yapmak değildir.
// Ayrı bir çalışma ortamı oluşturur ve uygun sistemlerde gerçek paralel hesaplama yapılmasını sağlar.
// Dart isolate'lar arasında normalde ortak mutable memory (değiştirilebilir ortak bellek) kullanmaz.
// isolate'lar haberleşmek için mesajlaşma mekanizması kullanır.
void main() async {
  print('main işlem başladı');

  // ayrı bir isolate üzerinde çalıştırılır.
  final result = await Isolate.run(() {
    print('worker: hesaplama yapılıyor.');

    return 100 * 200;
  });

  print('main sonuc: $result');

  final receivePort = ReceivePort();
  // isolate.spawn(): Yeni bir Isolate oluşturur.
  // receivePort.sendPort: Worker'a mesaj gönderebilmesi için Main'in portunu verir.
  await Isolate.spawn(worker, receivePort.sendPort);

  // Burada listen() kullanmamızın nedeni birden fazla mesajın gelebilmesine izin vermesidir.
  receivePort.listen((message) {
    print('main: gelen sonuc = $message');
    receivePort.close();
  });

  final worker2ReceivePort = ReceivePort();

  await Isolate.spawn(worker2, worker2ReceivePort.sendPort);

  worker2ReceivePort.listen((message) {
    print('message: $message');
    if (message is SendPort) {
      workerStopPort = message;
      print('main: worker hazır');

      // worker'a 25 gönder
      message.send(25);
    } else if (message is int) {
      print(' main sonuc = $message');

      // worker'a kapanma mesajı gönderiyoruz, artık kullanılmayacak
      workerStopPort?.send('stop');
      worker2ReceivePort.close();
    }
  });
}

Future<void> main2() async {
  print('program main2 başladı');

  // ana isolate üzerinde çalışan timer
  int counter = 0;

  final timer = Timer.periodic(Duration(milliseconds: 200), (timer) {
    counter++;
    print('main timer: $counter');

    if (counter == 5) {
      timer.cancel();
    }
  });

  // ayrı isolate üzerinden hesaplama
  final result = await Isolate.run(() {
    print('worker isolate başladı');
    int sum = 0;

    for (int i = 0; i < 100_000_000; i++) {
      sum += i;
    }

    print('worker isolate hesaplama tamamlandı');
    return sum;
  });

  print('main2 hesaplama sonucu: $result');
}

// sürekli çalışan bir worker, tek seferlik bir iş değil;
// - main isolate görev gönderir, worker görevi işler, sonucu gönderir , main yeni görevler gönderir, worker tekrar verir ...
// Bu durum için mesajlaşma kullanılır, sendPort ve receivePort
void worker(SendPort sendport) {
  print('woeker çalışmaya başladı');

  final result = 100 * 30;

  sendport.send(result);
}

// çift yönlü mesajlaşma
void worker2(SendPort sendPort) {
  final workerReceivePort = ReceivePort();

  // worker kendi mesaj alma adresini main'e gönderiyor.
  sendPort.send(workerReceivePort.sendPort);

  workerReceivePort.listen((message) {
    if (message == 'stop') {
      workerReceivePort.close();
      return;
    }

    if (message is int) {
      print('worker gelen sayi = $message');

      final result = message * 2;
      sendPort.send(result);
    }
  });
}

// Worker'ın mesaj gönderme adresini saklamak için
SendPort? workerStopPort;

// CPU-intensive, işlemcinin yoğun şekilde hesaplama yapmasını gerektiren işlemlerdir.
// CPU yoğun işlemler için compute() fonksiyonunu sunar.
Map<String, dynamic> parseJson(String jsonString) {
  return jsonDecode(jsonString);
}
