import 'package:flutter/material.dart';

class AppColors {
  // --- Couleurs Principales ---
  static const Color primaryBlue = Color(0xFF5E81AC); // Boutons principaux, actions
  static const Color scaffoldBackground = Color.fromARGB(255, 245, 245, 245); // Fond des écrans
  static const Color divider = Color.fromARGB(255, 203, 203, 203);     // Lignes de séparation fines
  // --- Typographie ---
  static const Color textDark = Color(0xFF2E3A59);    // Titres, textes importants
  static const Color textGrey = Color(0xFF8F9BB3);    // Sous-titres, descriptions

  // --- Avatars (Team Building) ---
  static const Color avatarBg = Color(0xFFE8EAF6);    // Fond violet/bleu clair des avatars
  static const Color avatarIcon = Color(0xFF7986CB);  // Couleur des icônes (hommes/femmes)

  // --- États (Résumé) ---
  static const Color success = Color(0xFF69B698);     // Vert doux (Présent)
  static const Color error = Color(0xFFE37C66);   
  
  static const Color actionGreen = Color(0xFF588173);    // Rouge doux (Absent)
}

class AppTextStyles {
  // Gros titres (ex: "Team Building")
  static const TextStyle heading = TextStyle(
    fontSize: 26, 
    fontWeight: FontWeight.bold, 
    color: AppColors.textDark
  );
  
  // Sous-titres importants (ex: "Mission Complétée", Nom du Leader)
  static const TextStyle subHeading = TextStyle(
    fontSize: 20, 
    fontWeight: FontWeight.bold, 
    color: AppColors.textDark
  );

  // Titres de section (ex: "Team Leader", "Team Members")
  static const TextStyle sectionTitle = TextStyle(
    fontSize: 14, 
    color: AppColors.textGrey,
    fontWeight: FontWeight.w500
  );

  // Corps de texte standard
  static const TextStyle body = TextStyle(
    fontSize: 14, 
    color: AppColors.textGrey,
  );
  
  // Valeurs chiffrées (ex: "2h 30m", "83%")
  static const TextStyle statValue = TextStyle(
    fontSize: 18, 
    fontWeight: FontWeight.w600, 
    color: AppColors.textDark
  );
}