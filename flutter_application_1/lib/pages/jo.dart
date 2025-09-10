import 'package:http/http.dart' as http;

void main(List<String> arguments) async {
  print('AAA');
  http
      .get(Uri.parse('http://10.34.10.169:3000/customers'))
      .then((value) => print(value.body));
  print('CCC');
}

Future<void> testAsync() {
  return Future.delayed(const Duration(seconds: 2), () => print("BBB"));
}
