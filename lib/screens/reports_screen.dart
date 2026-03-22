import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ✅ MediaQuery
    double w = MediaQuery.of(context).size.width;

    return Center(
      child: Text(
        'Reports',
        style: TextStyle(
          fontFamily: 'Lato',
          fontSize: w * 0.055, // 🔥 responsive
          fontWeight: FontWeight.w700,
          color: kPrimary,
        ),
      ),
    );
  }
}