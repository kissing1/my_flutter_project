import 'dart:convert';
import 'dart:developer';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/internal_config.dart';
import 'package:flutter_application_1/model/request/customers_%20profile_put_req.dart';
import 'package:flutter_application_1/model/response/customers_%20profile_get_res.dart';
import 'package:flutter_application_1/model/response/customers_%20profile_put_res.dart';
import 'package:flutter_application_1/pages/showtrip_copy.dart';

import 'package:http/http.dart' as http;

class Profile extends StatefulWidget {
  final int userId; // required parameter
  final String? id; // optional parameter

  const Profile({super.key, required this.userId, this.id});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // Customer data
  CustomersProfileGetRes? customer;

  // TextEditingController
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController imageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUserProfile();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    imageController.dispose();
    super.dispose();
  }

  Future<void> loadUserProfile() async {
    final data = await userProfile(widget.userId);
    if (data != null) {
      setState(() {
        customer = data;

        // เติมค่าให้ TextEditingController
        nameController.text = customer!.fullname;
        phoneController.text = customer!.phone;
        emailController.text = customer!.email;
        imageController.text = customer!.image;
      });
    }
  }

  Future<CustomersProfileGetRes?> userProfile(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('$API_ENDPOINT/customers/$userId'),
      );

      if (response.statusCode == 200) {
        // ใช้ fromJson ของ Model ที่ import มา
        final customerData = CustomersProfileGetRes.fromJson(
          json.decode(response.body),
        );
        return customerData;
      } else {
        log('Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      log(e.toString());
      return null;
    }
  }

  // ใน class _ProfileState
  Future<void> updateCustomer(int userId) async {
    if (customer == null) return;

    final newName = nameController.text.trim();
    final newPhone = phoneController.text.trim();
    final newEmail = emailController.text.trim();
    final newImage = imageController.text.trim();

    if (newName.isEmpty || newPhone.isEmpty || newEmail.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('กรุณากรอกข้อมูลให้ครบ')));
      return;
    }

    if (newName == customer!.fullname &&
        newPhone == customer!.phone &&
        newEmail == customer!.email &&
        newImage == customer!.image) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('ข้อมูลซ้ำ')));
      return;
    }

    setState(() {
      customer!.fullname = newName;
      customer!.phone = newPhone;
      customer!.email = newEmail;
      customer!.image = newImage;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('บันทึกเรียบร้อย')));

    final req = CustomersProfilePutReq(
      fullname: newName,
      phone: newPhone,
      email: newEmail,
      image: newImage,
    );

    try {
      final response = await http.put(
        Uri.parse('$API_ENDPOINT/customers/$userId'),
        headers: {"Content-Type": "application/json; charset=utf-8"},
        body: customersProfilePutReqToJson(req),
      );

      if (response.statusCode == 200) {
        final data = customersProfilePutResFromJson(response.body);
        log('Update success: ${response.body}');

        // ตรวจสอบว่า widget ยัง mount อยู่
        if (!mounted) return;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ShowtripCopy(userId: widget.userId),
          ),
        );
      } else {
        log('Update failed: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      log('Error: $e');
    }
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ยืนยันการยกเลิกสมาชิก'),
        content: const Text('คุณต้องการยกเลิกสมาชิกใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // ปิด dialog
            },
            child: const Text('ปิด'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context); // ปิด dialog ก่อน
              _deleteMember(); // เรียก API เพื่อลบสมาชิก
            },
            child: const Text('ยืนยัน'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteMember() async {
    try {
      final response = await http.delete(
        Uri.parse('$API_ENDPOINT/customers/${widget.userId}'),
        headers: {"Content-Type": "application/json; charset=utf-8"},
      );

      if (response.statusCode == 200) {
        // ลบสำเร็จ
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('สำเร็จ'),
            content: const Text('ลบข้อมูลสำเร็จ'),
            actions: [
              FilledButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('ปิด'),
              ),
            ],
          ),
        );
      } else {
        // ลบไม่สำเร็จ
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('ผิดพลาด'),
            content: const Text('ลบข้อมูลไม่สำเร็จ'),
            actions: [
              FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('ปิด'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      log('Error deleting member: $e');
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('ผิดพลาด'),
          content: Text('เกิดข้อผิดพลาด:$e'),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('ปิด'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลส่วนตัว'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                _confirmDelete();
              },
              child: const Text('ยกเลิกสมาชิก'),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: imageController.text.isNotEmpty
                  ? NetworkImage(imageController.text)
                  : const NetworkImage("https://via.placeholder.com/150"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'ชื่อ-นามสกุล',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'หมายเลขโทรศัพท์',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'อีเมล',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: 'รูปภาพ (URL)',
                border: OutlineInputBorder(),
              ),
              onChanged: (_) {
                setState(() {}); // refresh avatar
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                updateCustomer(widget.userId); // เรียก method แทน
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('บันทึกข้อมูล'),
            ),
          ],
        ),
      ),
    );
  }
}
