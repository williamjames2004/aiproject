import 'package:flutter/material.dart';
import '../../../../core/constants/app_strings.dart';

class AuthDescription extends StatelessWidget {
  const AuthDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      AppStrings.auth_description,
      textAlign: TextAlign.justify,
      style: TextStyle(
        fontSize: 15,
        height: 1.4,
        color: Colors.black87,
      ),
    );
  }
}