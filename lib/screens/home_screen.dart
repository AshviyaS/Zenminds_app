import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onSwitchTab;

  const HomeScreen({super.key, required this.onSwitchTab});

  @override
  Widget build(BuildContext context) {

    // ✅ MediaQuery
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.05,
        vertical: h * 0.03,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Selection Menu',
            style: TextStyle(
              fontFamily: 'Lato',
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: kTextDark,
              height: 1.2,
            ),
          ),
          SizedBox(height: h * 0.008),

          const Text(
            'Analyze match and tournament performance data\nacross all formats.',
            style: TextStyle(
              fontFamily: 'Lato',
              fontSize: 13.5,
              fontWeight: FontWeight.w400,
              color: kTextGrey,
              height: 1.5,
            ),
          ),

          SizedBox(height: h * 0.035),

          _AnalysisCard(
            title: 'Match Analysis',
            description:
            'Explore detailed insights and performance breakdowns of players, teams, and match situations.',
            buttonLabel: 'View Match Analysis',
            icon: const _MatchAnalysisIcon(),
            onTap: () => onSwitchTab(1),
          ),

          SizedBox(height: h * 0.02),

          _AnalysisCard(
            title: 'Tournament  Analysis',
            description:
            'Explore detailed insights and performance breakdowns of players, teams, and match situations.',
            buttonLabel: 'View Tournament Analysis',
            icon: const _TournamentIcon(),
            onTap: () => onSwitchTab(2),
          ),

          SizedBox(height: h * 0.03),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────

class _AnalysisCard extends StatelessWidget {
  final String title;
  final String description;
  final String buttonLabel;
  final Widget icon;
  final VoidCallback onTap;

  const _AnalysisCard({
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    // ✅ MediaQuery inside widget also
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        w * 0.045,
        h * 0.02,
        w * 0.035,
        h * 0.008,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: kTextDark,
                  ),
                ),
                SizedBox(height: h * 0.008),

                Text(
                  description,
                  style: const TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w400,
                    color: kTextLight,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: h * 0.005),

                TextButton(
                  onPressed: onTap,
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        buttonLabel,
                        style: const TextStyle(
                          fontFamily: 'Lato',
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: kPrimary,
                        ),
                      ),
                      SizedBox(width: w * 0.01),
                      const Icon(
                        Icons.arrow_forward,
                        size: 14,
                        color: kPrimary,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: h * 0.01),
              ],
            ),
          ),

          SizedBox(width: w * 0.03),

          Padding(
            padding: EdgeInsets.only(top: h * 0.005),
            child: icon,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────

class _MatchAnalysisIcon extends StatelessWidget {
  const _MatchAnalysisIcon();

  @override
  Widget build(BuildContext context) {

    double w = MediaQuery.of(context).size.width;

    return SizedBox(
      width: w * 0.11,
      height: w * 0.11,
      child: Stack(
        children: const [
          Positioned(
            top: 0,
            right: 0,
            child: Icon(Icons.show_chart, color: kPrimary, size: 28),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: Icon(Icons.search, color: kPrimary, size: 22),
          ),
        ],
      ),
    );
  }
}

class _TournamentIcon extends StatelessWidget {
  const _TournamentIcon();

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.emoji_events_outlined,
      color: kPrimary,
      size: 38,
    );
  }
}