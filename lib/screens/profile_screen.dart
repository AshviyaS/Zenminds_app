import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../widgets/app_bar.dart';
import '../../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // ✅ MediaQuery
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: kBgColor,
      appBar: const ZenmindsAppBar(),

      body: Center(
        child: Text(
          'Profile',
          style: TextStyle(
            fontFamily: 'Lato',
            fontSize: w * 0.055, // 🔥 responsive
            fontWeight: FontWeight.w700,
            color: kPrimary,
          ),
        ),
      ),

      bottomNavigationBar: ZenmindsBottomNav(
        currentIndex: 0,
        onTap: (_) {
          Navigator.popUntil(context, (route) => route.isFirst);
        },
      ),
    );
  }
}