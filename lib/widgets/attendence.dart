
import 'package:flutter/material.dart';
import 'package:voyageur_app/config/theme.dart';

class AttendanceRow extends StatelessWidget {
  final String name;
  final bool isPresent;

  const AttendanceRow({super.key, required this.name, required this.isPresent});

  @override
  Widget build(BuildContext context) {
    final color = isPresent ? AppColors.success : AppColors.error;
    final statusText = isPresent ? "Présent" : "Absent";
    final iconData = isPresent ? Icons.check : Icons.close;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: color, 
              shape: BoxShape.circle,
            ),
            child: Icon(iconData, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 15),
          Text(
            name,
            style: const TextStyle(
              fontSize: 18, 
              color: Colors.black87, 
              fontWeight: FontWeight.w400
            ),
          ),
          const Spacer(),
          Text(
            statusText,
            style: TextStyle(
              fontSize: 16, 
              color: color, 
              fontWeight: FontWeight.w500
            ),
          ),
        ],
      ),
    );
  }
}