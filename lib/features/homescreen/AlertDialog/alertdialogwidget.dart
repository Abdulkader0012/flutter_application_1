
import 'package:flutter/material.dart';

import '../../../common/custom_text_field.dart';

class Alertdialog_widget extends StatelessWidget {
  Alertdialog_widget({super.key});

  final TextEditingController timeController = TextEditingController();
  final TextEditingController dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF0B0F3A),
      content: SizedBox(
        height: 300,
        child: Form(
          child: Column(
            children: [
              const SizedBox(height: 25),
              CustomTextField(
                controller: timeController,
                hintText: "Set Alarm Time",

                onSuffixPressed: () => timeController.clear(),
              ),
              const SizedBox(height: 20),


              CustomTextField(
                controller: timeController,
                hintText: "DD/MM/YY",

                onSuffixPressed: () => timeController.clear(),
              ),

              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6200EE),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (timeController.text.isNotEmpty && dateController.text.isNotEmpty) {
                        Navigator.pop(context, {
                          "time": timeController.text,
                          "date": dateController.text,
                          "isActive": true,
                        });
                      }
                    },
                    child: const Text("  Add  "),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
