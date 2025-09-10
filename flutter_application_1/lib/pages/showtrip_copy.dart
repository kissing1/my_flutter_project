import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/config/internal_config.dart';
import 'package:flutter_application_1/model/model_api.dart';
import 'package:flutter_application_1/pages/login.dart';
import 'package:flutter_application_1/pages/profile.dart';
import 'package:flutter_application_1/pages/tripsPage.dart';

import 'package:http/http.dart' as http;

class ShowtripCopy extends StatefulWidget {
  final int userId;
  const ShowtripCopy({super.key, required int this.userId});
  @override
  State<ShowtripCopy> createState() => _ShowtripCopyState();
}

class _ShowtripCopyState extends State<ShowtripCopy> {
  List<CustomersLoginResponse> trip = [];
  List<CustomersLoginResponse> trip_all_destination = [];
  bool isLoading = false;
  String? userId;

  Map<String, String> map_trip = {
    'ทั้งหมด': 'ทั้งหมด',
    'Asia': 'เอเชีย',
    'Africa': 'แอฟริกา',
    'Europe': 'ยุโรป',
    'North America': 'ทวีปอเมริกาเหนือ',
    'South America': 'อเมริกาใต้',
    'Australia': 'ออสเตรเลีย',
    'Antarctica': 'แอนตาร์กติกา',
    'Southeast_Asia': 'เอเชียตะวันออกเฉียงใต้',
  };

  @override
  void initState() {
    super.initState();
  }

  Future<void> loadTrips(String key, String value) async {
    setState(() {
      isLoading = true;
      trip_all_destination = [];
    });

    // โหลด trips ครั้งเดียว
    if (trip.isEmpty) {
      trip = await getTrips_continent();
      log('Total trips: ${trip.length}');
    }

    List<CustomersLoginResponse> result_found;
    if (key == 'ทั้งหมด') {
      // clone list แทนการชี้ตรง
      result_found = List.from(trip);
    } else {
      result_found = trip.where((t) => t.destinationZone == value).toList();
    }

    setState(() {
      trip_all_destination = result_found;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Trips'),
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == 'ข้อมูลส่วนตัว') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Profile(userId: widget.userId),
                  ),
                );
              } else if (value == 'ออกจากระบบ') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => loginPage()),
                );
                log('สำเร็จ');
              } else {
                log('ไม่ออก');
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text('ข้อมูลส่วนตัว'),
                value: "ข้อมูลส่วนตัว",
              ),
              PopupMenuItem(child: Text('ออกจากระบบ'), value: "ออกจากระบบ"),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: map_trip.entries.map((continent) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: ElevatedButton(
                    onPressed: () => loadTrips(continent.key, continent.value),
                    child: Text(continent.key),
                  ),
                );
              }).toList(),
            ),
          ),
          isLoading
              ? Expanded(child: Center(child: CircularProgressIndicator()))
              : Expanded(
                  child: ListView.builder(
                    itemCount: trip_all_destination.length,
                    itemBuilder: (context, index) {
                      final t = trip_all_destination[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 4,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                t.name.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              SizedBox(height: 10),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: 150,
                                    height: 120,
                                    child: Image.network(
                                      t.coverimage,
                                      fit: BoxFit.cover,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                            if (loadingProgress == null)
                                              return child;
                                            return Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            );
                                          },
                                      errorBuilder:
                                          (context, error, stackTrace) => Icon(
                                            Icons.broken_image,
                                            size: 100,
                                          ),
                                    ),
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'ประเทศ: ${t.country}',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                        Text(
                                          'ระยะเวลา: ${t.duration} วัน',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey[700],
                                          ),
                                        ),
                                        Text(
                                          '${t.price} บาท',
                                          style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.green[700],
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Align(
                                          alignment: Alignment
                                              .centerLeft, // <-- ชิดซ้าย
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                              foregroundColor: Colors
                                                  .white, // ตัวหนังสือสีขาว     // <-- สีฟ้า
                                            ),
                                            onPressed: () {
                                              log('--- Trip ถูกกด ---');
                                              log('Trip name: ${t.name}');
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      Tripspage(trip: t),
                                                ),
                                              );
                                            },
                                            child: Text("รายละเอียดเพิ่มเติม"),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  Future<List<CustomersLoginResponse>> getTrips_continent() async {
    var result = await http.get(Uri.parse('$API_ENDPOINT/trips'));
    log(result.statusCode.toString());
    return customersLoginResponseFromJson(result.body);
  }
}
