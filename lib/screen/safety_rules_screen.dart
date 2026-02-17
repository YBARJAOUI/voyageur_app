import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voyageur_app/widgets/custum_button.dart';
import 'package:voyageur_app/widgets/info_button.dart';
import 'package:voyageur_app/widgets/puces.dart';
import '../config/theme.dart';

class SafetyRulesScreen extends StatelessWidget {
  const SafetyRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        actions: const [
          InfoButton(),
          SizedBox(width: 15),
        ],
      ),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.4,
            child: Image.network(
              'https://img.freepik.com/free-photo/white-cloud-blue-sky_74190-2381.jpg',
              fit: BoxFit.cover,
            ),
          ),
          
          SafeArea(
            child: SingleChildScrollView(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Safety Rules",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 25),
                      const RuleItem(text: "Respectez bien le timing"),
                      const SizedBox(height: 15),
                      const RuleItem(text: "Apportez de l'eau"),
                      const SizedBox(height: 15),
                      const RuleItem(
                        text: "Pour les diabétiques ou toute autre condition médicale, apportez vos médicaments, dattes ou vos barres énergétiques, chocolat ou toute chose nécessaire."
                      ),
                      const SizedBox(height: 40),
                      CustomButton(
                        text: "Accepter et Continuer",
                        onPressed: () {
                          context.goNamed('join-session');
                        },
                        backgroundColor: AppColors.primaryBlue,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}