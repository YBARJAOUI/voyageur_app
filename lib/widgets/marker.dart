import 'package:flutter/material.dart';
import 'package:voyageur_app/config/theme.dart';

class MapMarker extends StatelessWidget {
  final String number;
  final String label;
  final bool isActive;

  const MapMarker({super.key, 
    required this.number,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final mainColor = isActive ? AppColors.primaryBlue : Colors.grey[400];

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 50,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: mainColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    number,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
        ),
        if (isActive)
          Positioned(
            bottom: -8,
            left: 14,
            child: Icon(Icons.arrow_drop_down, color: mainColor, size: 32),
          ),
      ],
    );
  }
}
