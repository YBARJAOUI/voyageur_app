import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voyageur_app/widgets/attendence.dart';
import 'package:voyageur_app/widgets/custum_button.dart';
import 'package:voyageur_app/widgets/info_button.dart';
import 'package:voyageur_app/widgets/labels_state.dart';
import '../config/theme.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: false,
        title: const Text("Résumé", style: AppTextStyles.subHeading),
        actions: const [
          InfoButton(),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 10),
                        const Text(
                          "Mission Complétée 🎉",
                          style: TextStyle(
                            fontSize: 22, 
                            fontWeight: FontWeight.w600, 
                            color: AppColors.textDark
                          ),
                        ),
                        const SizedBox(height: 35),
                        const StatRow(label: "Étapes Complétées :", value: "4 / 4"),
                        const SizedBox(height: 15),
                        const StatRow(label: "Temps Total:", value: "2h 30m"),
                        const SizedBox(height: 15),
                        const StatRow(label: "Participation:", value: "83%"),
                        const SizedBox(height: 30),
                        const Divider(thickness: 1, color: AppColors.divider),
                        const SizedBox(height: 30),
                        const AttendanceRow(name: "Ammar", isPresent: true),
                        const AttendanceRow(name: "Olivia", isPresent: true),
                        const AttendanceRow(name: "Mehdi", isPresent: false),
                        const Spacer(),
                        CustomButton(
                          text: "Back to Map",
                          onPressed: () {
                             context.pushNamed('team-building'); 
                          },
                          backgroundColor: AppColors.primaryBlue,
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}


