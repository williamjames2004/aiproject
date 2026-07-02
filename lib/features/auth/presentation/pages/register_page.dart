import 'dart:convert';
import 'package:http/http.dart' as http;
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
import 'package:awesome_dialog/awesome_dialog.dart';

class RegisterPage extends StatefulWidget{
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}
class _RegisterPageState extends State<RegisterPage> {

  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final countryController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool hidePassword = true;
  bool hideConfirmPassword = true;
  bool isLoading = false;

  Widget buildInput(controller, hint, icon,
      {bool obscure = false, Widget? suffix}) {

    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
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
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  const AuthHeader(),

                  const SizedBox(height: 30),

                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.70),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),

                    child: Column(
                      children: [
                        AuthLabel(text: AppStrings.namelabel),
                        AuthTextField(
                          controller: nameController,
                          hint: AppStrings.nameplaceholder,
                          icon: Icons.person_outline,
                        ),

                        const SizedBox(height: 15),
                        AuthLabel(text: AppStrings.mobilenolabel),
                        AuthTextField(
                          controller: mobileController,
                          hint: AppStrings.mobilenoplaceholder,
                          icon: Icons.phone,
                        ),

                        const SizedBox(height: 15),
                        AuthLabel(text: AppStrings.emaillabel),
                        AuthTextField(
                          controller: emailController,
                          hint: AppStrings.emailplaceholder,
                          icon: Icons.email_outlined,
                        ),

                        const SizedBox(height: 15),
                        AuthLabel(text: AppStrings.countrylabel),
                        AuthTextField(
                          controller: countryController,
                          hint: AppStrings.countryplaceholder,
                          icon: Icons.public,
                        ),

                        const SizedBox(height: 15),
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

                        const SizedBox(height: 15),
                        AuthLabel(text: AppStrings.conpasslabel),
                        AuthTextField(
                          controller: confirmPasswordController,
                          hint: AppStrings.conpassplaceholder,
                          icon: Icons.lock_outline,
                          obscureText: hideConfirmPassword,
                          suffixIcon: IconButton(
                            icon: Icon(
                              hideConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                hideConfirmPassword = !hideConfirmPassword;
                              });
                            },
                          ),
                        ),

                        const SizedBox(height: 25),

                        // SizedBox(
                        //   width: double.infinity,
                        //   height: 50,
                        //   child: ElevatedButton(
                        //
                        //     style: ElevatedButton.styleFrom(
                        //       shape: RoundedRectangleBorder(
                        //         borderRadius: BorderRadius.circular(30),
                        //       ),
                        //       padding: EdgeInsets.zero,
                        //     ),
                        //
                        //     onPressed: isLoading ? null : registerUser,
                        //
                        //     child: Ink(
                        //       decoration: const BoxDecoration(
                        //         gradient: LinearGradient(
                        //           colors: [
                        //             Color(0xff8ED1C6),
                        //             Color(0xff6AA9E9),
                        //           ],
                        //         ),
                        //         borderRadius:
                        //         BorderRadius.all(Radius.circular(30)),
                        //       ),
                        //
                        //       child: Center(
                        //         child: isLoading
                        //             ? const CircularProgressIndicator(
                        //           color: Colors.white,
                        //         )
                        //             : const Text(
                        //           "Create Account",
                        //           style: TextStyle(
                        //             fontSize: 16,
                        //             fontWeight: FontWeight.bold,
                        //             color: Colors.white,
                        //           ),
                        //         ),
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        AuthButton(
                          text: AppStrings.createaccount,
                          isLoading: context.watch<AuthBloc>().state is AuthLoading,
                          onPressed: () {
                            context.read<AuthBloc>().add(
                              RegisterEvent(
                                nameController.text,
                                mobileController.text,
                                emailController.text,
                                countryController.text,
                                passwordController.text,
                                confirmPasswordController.text,
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 20),
                        AuthFooter(
                          text: AppStrings.loglinkcontent,
                          actionText: AppStrings.loginbtn,
                          onTap: () {
                            Navigator.pushNamed(context, AppRoutes.login);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }
}