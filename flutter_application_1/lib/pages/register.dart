import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/internal_config.dart';
import 'package:flutter_application_1/model/request/customers_%20register_post_req.dart';
import 'package:flutter_application_1/pages/login.dart';
import 'dart:developer';
import 'package:http/http.dart' as http;

class Register extends StatefulWidget {
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _lastname = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _Confirmpassword = TextEditingController();
  final TextEditingController _phonenumber = TextEditingController();
  final TextEditingController _image = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _lastname.dispose();
    _email.dispose();
    _password.dispose();
    _Confirmpassword.dispose();
    _phonenumber.dispose();
    _image.dispose();
    super.dispose();
  }

  String responseText = '';
  String fullname = '';
  Future<void> membership() async {
    if (_password.text != _Confirmpassword.text) {
      setState(() {
        responseText = 'รหัสผ่านไม่ถูกต้อง';
      });
    } else {
      fullname = "${_name}+${_lastname}";
      final req = CustomersRegisterPostReq(
        fullname: _name.text,
        phone: _phonenumber.text,
        email: _email.text,
        password: _password.text,
        image: _image.text,
      );
      try {
        final response = await http.post(
          Uri.parse('$API_ENDPOINT/customers'),
          headers: {"Content-Type": "application/json; charset=utf-8"},
          body: customersRegisterPostReqToJson(req),
        );
        log('Response status: ${response.statusCode}');
        if (response.statusCode == 200) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => loginPage()),
          );
        }
      } catch (e) {
        setState(() {
          responseText = 'เกิดข้อผิดพลาด: $e';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียนสมาชิกใหม่')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(5.0),
              child: Text(
                'ชื่อ-นามสกุล',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: _name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(5.0),
              child: Text(
                'หมายเลขโทรศัพท์',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: _phonenumber,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(5.0),
              child: Text(
                'อีเมล์',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: _email,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(5.0),
              child: Text(
                'รหัสผ่าน',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: _password,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(5.0),
              child: Text(
                'ยืนยันรหัสผ่าน',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(10.0),
              child: TextField(
                controller: _Confirmpassword,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderSide: BorderSide(width: 2)),
                ),
              ),
            ),

            Center(
              child: FilledButton(
                onPressed: membership,
                child: Text('สมัครสมาชิก'),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => loginPage()),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),

                    child: Center(child: Text('หากมีบัญชีอยู่แล้ว?')),
                  ),
                ),
                SizedBox(width: 50),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(child: Text('เข้าสู้ระบบ')),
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
          ],
        ),
      ),
    );
  }
}
