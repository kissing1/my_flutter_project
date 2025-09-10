import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/AppModel.dart';
import 'package:flutter_application_1/pages/log.dart';
import 'package:flutter_application_1/pages/login.dart';
import 'package:flutter_application_1/pages/showtrip_copy.dart';
import 'package:provider/provider.dart';

// import 'package:flutter_application_1/pages/yoyo.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  Myapp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => Appmodel(),
      child: MaterialApp(home: loginPage()),
    );
  }
}
