import 'package:flutter/material.dart';

class ComponentWidget extends StatelessWidget {
  final String title;
  final String Description;
  final String images;

  const ComponentWidget({
    super.key,
    required this.title,
    required this.Description,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return Column(
      children: [
        ClipRRect(
          borderRadius:  BorderRadius.only(
            bottomLeft: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
          child: Image.asset(
            images,
            height: screenHeight * 0.5,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(

              );
            },
          ),
        ),

         SizedBox(height: 40),

        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:  TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
               SizedBox(height: 20),
              Text(
                Description,
                style:  TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}