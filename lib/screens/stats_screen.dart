import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.04,
        vertical: h * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ── Title
          Text(
            "Overview statistics",
            style: TextStyle(
              fontSize: w * 0.045,
              fontWeight: FontWeight.w700,
              color: kTextDark,
            ),
          ),

          SizedBox(height: h * 0.02),

          // ── Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: statsList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: w * 0.03,
              mainAxisSpacing: h * 0.02,
              childAspectRatio: 1.4,
            ),
            itemBuilder: (context, index) {
              final item = statsList[index];
              return _buildCard(item['title']!, item['value']!, w, h);
            },
          ),

          SizedBox(height: h * 0.03),

          // ── Breakdown Title
          Text(
            "Scoring Type Breakdown",
            style: TextStyle(
              fontSize: w * 0.035,
              fontWeight: FontWeight.w600,
              color: kTextDark,
            ),
          ),

          SizedBox(height: h * 0.015),

          // ── Breakdown Bar (🔥 NEW)
          _buildBreakdownBar(w),

          SizedBox(height: h * 0.02),
        ],
      ),
    );
  }

  // ── Card UI
  Widget _buildCard(String title, String value, double w, double h) {
    return Container(
      padding: EdgeInsets.all(w * 0.035),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Title + icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: w * 0.032,
                  color: Colors.grey,
                ),
              ),
              Icon(
                Icons.play_circle_fill,
                color: kPrimary,
                size: w * 0.05,
              ),
            ],
          ),

          Spacer(),

          // Value
          Text(
            value,
            style: TextStyle(
              fontSize: w * 0.06,
              fontWeight: FontWeight.bold,
              color: kTextDark,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildBreakdownBar(double w) {
    final data = [
      {"label": "0", "value": 57},
      {"label": "1", "value": 23},
      {"label": "2", "value": 6},
      {"label": "3", "value": 23},
      {"label": "4", "value": 8},
      {"label": "5", "value": 0},
      {"label": "6", "value": 5},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ── TOP BAR (SCROLLABLE ✅)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: data.map((item) {
              int value = item['value'] as int;

              // 👇 width based on percentage
              double boxWidth = (value == 0 ? 5 : value) * 3;

              return Container(
                width: boxWidth,
                height: 40,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: kPrimary.withOpacity(0.25 + (value / 100)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    item['label'].toString(),
                    style: TextStyle(
                      fontSize: w * 0.028,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),

        SizedBox(height: 10),

        // ── BOTTOM ROW (SCROLLABLE + SAME WIDTH ✅)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: data.map((item) {
              int value = item['value'] as int;
              double boxWidth = (value == 0 ? 5 : value) * 3;

              return Container(
                width: boxWidth,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  children: [

                    // % TEXT
                    Text(
                      "$value%",
                      style: TextStyle(
                        fontSize: w * 0.028,
                        fontWeight: FontWeight.w600,
                        color: kTextDark,
                      ),
                    ),

                    SizedBox(height: 4),

                    // DOT BUTTON
                    Container(
                      width: w * 0.035,
                      height: w * 0.035,
                      decoration: const BoxDecoration(
                        color: kPrimary,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.play_arrow,
                        size: w * 0.025,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ── Data list
List<Map<String, String>> statsList = [
  {"title": "Runs", "value": "326"},
  {"title": "Balls", "value": "542"},
  {"title": "Extras", "value": "18"},
  {"title": "Wickets", "value": "10"},
  {"title": "Scoring Shots", "value": "128"},
  {"title": "Dot Balls", "value": "172"},
  {"title": "False Shots", "value": "24"},
  {"title": "Balls Per Boundary", "value": "18.7"},
  {"title": "Runs Saved", "value": "128"},
  {"title": "Runs Misfielded", "value": "172"},
  {"title": "Strike Rate(Batting)", "value": "80.00"},
  {"title": "Strike Rate(Bowling)", "value": "50.00"},
];