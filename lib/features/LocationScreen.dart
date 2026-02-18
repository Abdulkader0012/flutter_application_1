import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/common/custom_button.dart';
import 'package:flutter_application_1/features/homescreen/home_screen.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

import '../common/custom_text_field.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final seacrchController = TextEditingController();
  final timeController = TextEditingController();
  final String token = "1234567890";
  var uuid = const Uuid();
  List<dynamic> listOfLocation = [];
  @override
  void initState() {
    seacrchController.addListener(() {
      _onChange();
    });
    super.initState();
  }

  _onChange() {
    placeSuggestion(seacrchController.text);
  }

  void placeSuggestion(String input) async {
    const String apiKey = "AIzaSyDq7C9dIxcbMYwgnOuZYFezQ0_d1SGZEnA";
    try {
      String bassedUrl =
          "https://maps.googleapis.com/maps/api/place/autocomplete/json";

      String request =
          "$bassedUrl?inpute=$input&key=apiKey&sessiontoken=$token";
      var response = await http.get(Uri.parse(request));
      var data = json.decode(response.body);
      if (kDebugMode) {
        print(data);
      }
      if (response.statusCode == 200) {
        setState(() {
          listOfLocation = json.decode(response.body)["prediction"];
        });
      } else {}
      throw Exception("Fail to  lode");
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0B0F3A), Color(0xFF0A1B4D)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 72),
                Text(
                  "Welcome! Your Smart\nTravel Alarm",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFFFFFFF),
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 16),

                // Subtitle
                Text(
                  "Stay on schedule and enjoy every\nmoment of your journey.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFFE0E0E0),
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 63),

                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    "assets/images/mountain.png",
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 92),

                CustomTextField(
                  controller: timeController,
                  hintText: "Set Alarm Time",
                  suffixIcon: Icons.add_location,
                  suffixIconColor: Color(0XFFFFFFFF),
                  onSuffixPressed: () => timeController.clear(),
                ),

                Visibility(
                  visible: seacrchController.text.isEmpty ? false : true,
                  child: Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: listOfLocation.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {},
                          child: ListTile(
                            title: Text(
                              listOfLocation[index]["description"],
                              style: TextStyle(color: Color(0XFFFFFFFF)),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Home Button
                CustomButton(
                  text: "Home",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HomeScreen()),
                    );
                  },
                ),

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
