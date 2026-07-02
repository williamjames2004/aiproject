import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/gradient_button.dart';
import '../../../../core/widgets/gradient_button_2.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/routes/app_routes.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_description.dart';

class AuthChoicePage extends StatelessWidget {
  const AuthChoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.bgimage),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                const SizedBox(height: 120),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 50),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        children: [
                          const AuthHeader(),
                          const SizedBox(height: 20),
                          const AuthDescription(),
                          const SizedBox(height: 30),

                          GradientButton(
                            text: AppStrings.loginbtn,
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, AppRoutes.login
                              );
                            },
                            icon: Icon(Icons.login, color: Colors.white),
                          ),

                          const SizedBox(height: 18),

                          GradientButton2(
                            text: AppStrings.createaccount,
                            onPressed: () {
                              Navigator.pushNamed(
                                  context, AppRoutes.register
                              );
                            },
                            icon: Icon(Icons.create, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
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