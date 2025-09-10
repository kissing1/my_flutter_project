import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/model_api.dart';

class Tripspage extends StatefulWidget {
  final CustomersLoginResponse trip; // เก็บข้อมูล trip

  const Tripspage({super.key, required this.trip}); // constructor รับค่า trip

  @override
  State<Tripspage> createState() => _TripspageState();
}

class _TripspageState extends State<Tripspage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.trip.name)), // ใช้ widget.trip
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // ข้อความชิดซ้าย
          children: [
            Image.network(
              widget.trip.coverimage,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  SizedBox(height: 200, child: Icon(Icons.broken_image)),
            ),
            SizedBox(height: 16),
            Text(
              widget.trip.name.toUpperCase(), // ตัวใหญ่
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              '${widget.trip.country} • ${widget.trip.destinationZone}',
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 8),
            Text(
              '${widget.trip.price} บาท',
              style: TextStyle(fontSize: 18, color: Colors.green[700]),
            ),
            SizedBox(height: 16),
            Text(widget.trip.detail, style: TextStyle(fontSize: 16)),
            Center(
              child: FilledButton(onPressed: () {}, child: Text('จองเลย')),
            ),
          ],
        ),
      ),
    );
  }
}
