import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BuildSocialButton extends StatelessWidget {
  const BuildSocialButton({super.key, required this.imagePath});

  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return  Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: SvgPicture.asset(
          imagePath,
          width: 30,
          height: 30,
        ),
      ),
    );
  }
}
