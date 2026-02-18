import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AlarmWidget extends StatelessWidget {
  final String time;
  final String date;
  final bool isActive;
  final VoidCallback onTap;
  const AlarmWidget({
    super.key,
    required this.time,
    required this.date,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: const Color(0xFF201A43),
        borderRadius: BorderRadius.circular(80.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // সময় (Time)
          Text(
            time,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white,
            ),
          ),

          // তারিখ (Date)
          Text(
            date,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),


          GestureDetector(
            onTap: onTap,
            child: Transform.scale(
              scale: 0.8,
              child: Switch(
                value: isActive,
                onChanged: (_) => onTap(),
                activeColor: Colors.white,
                activeTrackColor: const Color(0xFF6200EE),
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.grey.withValues(alpha: 0.3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}