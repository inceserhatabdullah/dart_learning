import 'dart:async';
import 'dart:convert';
import 'dart:isolate';

Future<void> main() async {
  final users = List.generate(
    100000,
    (index) => {'id': index, 'name': 'User $index'},
  );

  final jsonString = jsonEncode(users);

  // süreyi ölç
  final stopwatch = Stopwatch()..start();

  final timer = Timer.periodic(Duration(milliseconds: 10), (timer) {
    print('timer: ${stopwatch.elapsedMilliseconds} ms');
  });

  // json parsin ayrı isolate
  final result = await Isolate.run(() {
    return jsonDecode(jsonString);
  });

  print('Parsing tamamlandı: ${result.length}');

  //final result = jsonDecode(jsonString);
  // stopwatch.stop();

  timer.cancel();
}
