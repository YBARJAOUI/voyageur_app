import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voyageur_app/widgets/custum_button.dart';
import 'package:voyageur_app/widgets/info_button.dart';
import 'package:voyageur_app/widgets/member.dart';
import '../config/theme.dart';

class TeamBuildingScreen extends StatelessWidget {
  const TeamBuildingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        centerTitle: false,
        title: const Text("Team Building", style: AppTextStyles.heading),
        actions: const [
          InfoButton(),
          SizedBox(width: 10),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        height: 100,
                        width: 90,
                        color: AppColors.divider,
                        child: Image.network(
                          'https://via.placeholder.com/150',
                          fit: BoxFit.cover,
                          errorBuilder: (c, o, s) => const Icon(Icons.image, size: 40, color: AppColors.textGrey),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5),
                          Text("Activité", style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
                          SizedBox(height: 4),
                          Text("Découvrir Agadir", style: AppTextStyles.subHeading),
                          SizedBox(height: 4),
                          Text("Découvrir Agadir", style: AppTextStyles.body),
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 25),
                const Divider(thickness: 1, color: AppColors.divider),
                const SizedBox(height: 20),
                const Text("Team Leader", style: AppTextStyles.sectionTitle),
                const SizedBox(height: 15),
                const MemberTile(
                  name: "Mohamed Jabran", 
                  isLeader: true,
                ),
                const SizedBox(height: 10),
                const Divider(thickness: 1, color: AppColors.divider),
                const SizedBox(height: 20),
                const Text("Team Members", style: AppTextStyles.sectionTitle),
                const SizedBox(height: 15),
                Column(
                  children: const [
                    MemberTile(name: "Olivia", isFemale: true,),
                    MemberTile(name: "Mehdi", isFemale: false,),
                    MemberTile(name: "Lina", isFemale: true),
                  ],
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: CustomButton(
                    text: "Start Team Building",
                    onPressed: () {
                      context.pushNamed('location-detail');
                    },
                    backgroundColor: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}