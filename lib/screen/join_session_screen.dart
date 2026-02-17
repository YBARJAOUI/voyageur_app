import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:voyageur_app/widgets/info_button.dart';
import '../config/theme.dart';

class JoinSessionScreen extends StatelessWidget {
  const JoinSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => (),
        ),
        centerTitle: false,
        title: const Text("Choix d'Activité", style: TextStyle(
          color: AppColors.textDark,
          fontSize: 20,
          fontWeight: FontWeight.w600
        )),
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
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          image: const DecorationImage(
                            image: NetworkImage("https://i.pravatar.cc/150?u=Mohamed"), 
                            fit: BoxFit.cover,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            )
                          ]
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Mohamed Jabran",
                        style: TextStyle(
                          fontSize: 22, 
                          fontWeight: FontWeight.bold, 
                          color: AppColors.textDark
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Team Leader",
                        style: TextStyle(
                          fontSize: 16, 
                          color: AppColors.textGrey
                        ),
                      ),
                      
                      const Spacer(),
                      
                      const Divider(
                        color:AppColors.divider, 
                        thickness: 1, 
                        height: 40
                      ),
                      const Spacer(),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.actionGreen,
                              width: 2
                            ),
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                context.pushNamed('leader-start');
                              },
                              borderRadius: BorderRadius.circular(12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.groups_rounded, 
                                    color: AppColors.actionGreen, 
                                    size: 28
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    "Rejoindre Session",
                                    style: TextStyle(
                                      color: AppColors.actionGreen,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}