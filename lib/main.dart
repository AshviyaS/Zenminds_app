import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'widgets/app_bar.dart';
import 'widgets/bottom_nav.dart';
import 'screens/home_screen.dart';
import 'screens/filters_screen.dart';
import 'screens/stats_screen.dart';
import 'screens/reports_screen.dart';

void main() {
  runApp(const ZenmindsApp());
}

// ─────────────────────────────────────────────────────────────
//  APP ROOT
// ─────────────────────────────────────────────────────────────
class ZenmindsApp extends StatelessWidget {
  const ZenmindsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zenminds Solutions',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Lato',
        scaffoldBackgroundColor: kBgColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimary,
          primary: kPrimary,
        ),
      ),
      home: const MainShell(),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  MAIN SHELL
//  - Holds AppBar + BottomNav on all tab screens
//  - Passes onSwitchTab to HomeScreen so cards can switch tabs
// ─────────────────────────────────────────────────────────────
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // ── switches the bottom nav tab
  void _switchTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    // ── pages list built here so HomeScreen receives onSwitchTab
    final List<Widget> pages = [
      HomeScreen(onSwitchTab: _switchTab), // index 0
      const FiltersScreen(),               // index 1 ← Match Analysis goes here
      const StatsScreen(),                 // index 2 ← Tournament Analysis goes here
      const ReportsScreen(),               // index 3
    ];

    return Scaffold(
      backgroundColor: kBgColor,
      appBar: const ZenmindsAppBar(),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: ZenmindsBottomNav(
        currentIndex: _currentIndex,
        onTap: _switchTab,
      ),
    );
  }
}
