import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

Future<void> main() async {
  final controller = StreamController<double>();

  controller.stream.listen(
    (data) {
      print('sıcaklık $data, ${data > 30 ? 'Uyarı' : ''}');
    },
    onError: (error) {
      print(error);
    },
    onDone: () {
      print('akış tamamlandı');
    },
  );

  controller.add(22.5);
  controller.add(28);
  controller.add(32.5);

  await controller.close();

  try {
    await fetchPost();
  } catch (e) {
    print('hata: $e');
  }
}

Future<void> fetchPost() async {
  final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1');

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    print(JsonEncoder.withIndent('  ').convert(data));

    final post = Post.fromJson(data);
  } else {
    throw Exception('istek basarısız: ${response.statusCode}');
  }
}

class Post {
  final int userId;
  final int id;
  final String title;
  final String body;

  Post({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  // Post.fromJson() JSON verisini alıp bir Post nesnesi oluşturur.
  factory Post.fromJson(Map<String, dynamic> data) {
    return Post(
      userId: data['userId'],
      id: data['id'],
      title: data['title'],
      body: data['body'],
    );
  }
}
