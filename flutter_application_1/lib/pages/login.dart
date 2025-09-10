import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/internal_config.dart';
import 'package:flutter_application_1/model/request/customer_login_post_req.dart';
import 'package:flutter_application_1/model/response/customer_login_post_res.dart';

import 'package:flutter_application_1/pages/showtrip_copy.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/pages/register.dart';

import 'dart:developer';

class loginPage extends StatefulWidget {
  const loginPage({super.key});

  @override
  State<loginPage> createState() => _loginPageState();
}

class _loginPageState extends State<loginPage> {
  final TextEditingController _phoneController = TextEditingController(
    text: '0817399999',
  );
  final TextEditingController _passwordController = TextEditingController(
    text: '1111',
  );

  String responseText = '';

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    final req = CustomerLoginPostRequest(
      phone: _phoneController.text,
      password: _passwordController.text,
    );

    try {
      final response = await http.post(
        Uri.parse('$API_ENDPOINT/customers/login'),
        headers: {"Content-Type": "application/json; charset=utf-8"},
        body: customerLoginPostRequestToJson(req),
      );

      log('Response status: ${response.statusCode}');
      log('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final data = customerLoginPostResponseFromJson(response.body);
        setState(() {
          responseText = 'เข้าสู่ระบบสำเร็จ: ${data.message}';
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ShowtripCopy(userId: data.customer.idx),
          ),
        );
      } else {
        setState(() {
          responseText = 'เข้าสู่ระบบไม่สำเร็จ: ${response.body}';
        });
      }
    } catch (e) {
      setState(() {
        responseText = 'เกิดข้อผิดพลาด: $e';
      });
    }
  }

  void register() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Register()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60),
              Padding(
                padding: EdgeInsetsGeometry.only(bottom: 10, left: 30),
                child: Image.asset(
                  'assets/images/Google-Trips.jpg',
                  width: 350,
                  height: 250,
                ),
              ),

              const Padding(
                padding: EdgeInsets.all(10.0),
                child: Text(
                  'เข้าสู่ระบบ',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'หมายเลขโทรศัพท์',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'รหัสผ่าน',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ElevatedButton(
                    onPressed: register,
                    child: const Text('ลงทะเบียนใหม่'),
                  ),
                  FilledButton(
                    onPressed: login,
                    child: const Text('เข้าสู่ระบบ'),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Text(
                  responseText,
                  style: const TextStyle(fontSize: 16, color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
