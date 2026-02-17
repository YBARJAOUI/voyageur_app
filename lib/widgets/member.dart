import 'package:flutter/material.dart';
import '../config/theme.dart';

class MemberTile extends StatelessWidget {
  final String name;
  final bool isLeader;
  final bool isFemale; 

  const MemberTile({
    super.key,
    required this.name,
    this.isLeader = false,
    this.isFemale = false, 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 24,
            // Si c'est le leader, pas de fond (ou photo), sinon couleur du thème
            backgroundColor: isLeader ? Colors.transparent : AppColors.avatarBg,
            child: isLeader 
              ? ClipOval(
                  child: Image.network(
                     "https://i.pravatar.cc/150?u=Mohamed", // Placeholder pour le leader
                     width: 48, height: 48, fit: BoxFit.cover,
                     errorBuilder: (_,__,___) => const Icon(Icons.person, size: 30, color: AppColors.primaryBlue),
                  ),
                )
              : Icon(
                  isFemale ? Icons.face_3 : Icons.face_6, // Icônes natives Flutter
                  color: AppColors.avatarIcon,
                  size: 28,
                ),
          ),
          const SizedBox(width: 15),
          
          // Textes
          Expanded(
            child: Text(
              name,
              style: isLeader 
                  ? AppTextStyles.subHeading.copyWith(fontSize: 18) // Style pour Leader
                  : AppTextStyles.subHeading.copyWith(fontSize: 16, fontWeight: FontWeight.normal, color: Colors.black54), // Style pour Membre
            ),
          ),
        ],
      ),
    );
  }
}