import 'package:flutter/material.dart';
import '../config/theme.dart';

class InfoButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isMapMode; 

  const InfoButton({
    super.key,
    this.onPressed,
    this.isMapMode = false, 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isMapMode ? Colors.white : Colors.transparent,
        border: isMapMode 
            ? null 
            : Border.all(color: AppColors.primaryBlue.withOpacity(0.3), width: 2),
        boxShadow: isMapMode
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ]
            : null,
      ),
      
    
      child: IconButton(
        padding: EdgeInsets.zero, 
        icon: const Icon(Icons.info_outline, size: 22),
        color: AppColors.primaryBlue,
        onPressed: onPressed ?? () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Info Button Pressed!")),
          );
        },
      ),
    );
  }
}