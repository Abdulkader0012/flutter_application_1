import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/homescreen/AlertDialog/alertdialogwidget.dart';

import '../../common/alarm_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> alarms = [
    {"time": "07:10 pm", "date": "Fri 21 Mar 2025", "isActive": false},
    {"time": "08:30 am", "date": "Sat 22 Mar 2025", "isActive": false},
    {"time": "10:00 pm", "date": "Sun 23 Mar 2025", "isActive": true},
  ];
  void addAlarm(){
    showDialog(
        context: context,
        builder: (context) {
      return Alertdialog_widget();
        });


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor:  Color(0xFF6A00FF),
        shape:  CircleBorder(),
        onPressed: addAlarm,
        child:  Icon(Icons.add, size: 30, color: Color(0xFFFFFFFF)),
      ),
      body: Container(
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B0F3A), Color(0xFF0A1B4D)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 SizedBox(height: 20),
                 Text(
                  "Selected Location",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                 SizedBox(height: 15),
                Container(
                  padding:  EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child:  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: Colors.white70),
                      SizedBox(width: 10),
                      Text(
                        "Add your location",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                    ],
                  ),
                ),
                 SizedBox(height: 20),
                 Text(
                  "Alarm",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                 SizedBox(height: 20),

                Expanded(
                  child: ListView.separated(
                    itemCount: alarms.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(height: 20),
                    itemBuilder: (context, index) {
                      return AlarmWidget(
                        time: alarms[index]['time'],
                        date: alarms[index]['date'],
                        isActive: alarms[index]['isActive'],
                        onTap: () {
                          setState(() {
                            alarms[index]['isActive'] = !alarms[index]['isActive'];
                          });
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}




