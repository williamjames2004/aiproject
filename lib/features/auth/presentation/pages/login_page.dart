import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/constants/app_strings.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_button.dart';
import '../widgets/auth_card.dart';
import '../widgets/auth_footer.dart';
import '../widgets/auth_label.dart';
import '../widgets/auth_text_filed.dart';
import 'package:shared_preferences/shared_preferences.dart';
class LoginPage extends StatefulWidget{
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) async {
          if (state is AuthSuccess) {
            final prefs = await SharedPreferences.getInstance();
            await prefs.setString("email", emailController.text);

            Navigator.pushNamed(context, AppRoutes.home);
          }
          if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.bgimage),
              fit: BoxFit.cover,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                child: Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    children: [
                      const AuthHeader(),
                      SizedBox(height: 20),
                      AuthCard(
                        child: Column(
                          children: [
                            AuthLabel(text: AppStrings.emaillabel),
                            AuthTextField(
                              controller: emailController,
                              hint: AppStrings.emailplaceholder,
                              icon: Icons.person_outline,
                            ),
                            SizedBox(height: 20),
                            AuthLabel(text: AppStrings.password),
                            AuthTextField(
                              controller: passwordController,
                              hint: AppStrings.passwordplaceholder,
                              icon: Icons.lock_outline,
                              obscureText: hidePassword,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  hidePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  setState(() {
                                    hidePassword = !hidePassword;
                                  });
                                },
                              ),
                            ),
                            SizedBox(height: 20),

                            AuthButton(
                              text: AppStrings.loginbtn,
                              isLoading: context.watch<AuthBloc>().state is AuthLoading,
                              onPressed: () {
                                context.read<AuthBloc>().add(
                                  LoginEvent(
                                    emailController.text,
                                    passwordController.text,
                                  ),
                                );
                              },
                            ),

                            SizedBox(height: 10),
                            AuthFooter(
                              text: AppStrings.reglinkcontent,
                              actionText: AppStrings.reglink,
                              onTap: () {
                                Navigator.pushNamed(context, AppRoutes.register);
                              },
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}