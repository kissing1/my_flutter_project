import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/internal_config.dart';
import 'package:http/http.dart' as http;

class Log extends StatefulWidget {
  const Log({super.key});

  @override
  State<Log> createState() => _LogState();
}

class _LogState extends State<Log> {
  Future<void> log_l() async {
    try {
      final response = await http.get(Uri.parse('$API_ENDPOINT/customers'));
      log('Status code: ${response.statusCode}');
      log('Response body: ${response.body}');
    } catch (e) {
      log('เกิด error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FilledButton(onPressed: log_l, child: const Text('hello')),
      ),
    );
  }
}
