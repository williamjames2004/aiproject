import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class GradientButton2 extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Widget icon;
  const GradientButton2({
    super.key,
    required this.text,
    required this.onPressed,
    required this.icon
  });

  @override
  Widget build(BuildContext context){
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.color1,
                AppColors.color2,
              ],
            ),
            borderRadius: BorderRadius.all(Radius.circular(30)),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                SizedBox(width: 10),
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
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