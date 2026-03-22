import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {

  int _selectedTab = 0;
  bool _showMore = false;

  final Map<String, bool> _batters = {
    'Virat Kohli': true,
    'Jasprit Bumrah': false,
    'Joe Root': false,
    'Steve Smith': false,
  };

  final Map<String, bool> _bowlers = {
    'Rashid Khan': false,
    'Jadeja': false,
    'Pat Cummins': true,
    'Steve Smith': false,
  };

  @override
  Widget build(BuildContext context) {

    // ✅ MediaQuery (IMPORTANT)
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.04,
            vertical: h * 0.025,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Global Filters',
                      style: TextStyle(
                        fontFamily: 'Lato',
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: kTextDark,
                      ),
                    ),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: EdgeInsets.symmetric(
                              horizontal: w * 0.035,
                              vertical: h * 0.01,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'SEARCH',
                            style: TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: w * 0.025),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _batters.updateAll((key, value) => false);
                              _bowlers.updateAll((key, value) => false);
                            });
                          },
                          child: const Text(
                            'CLEAR ALL',
                            style: TextStyle(
                              fontFamily: 'Lato',
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: kTextDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: h * 0.025),

                const Text(
                  'TOURNAMENT / ICC WORLD CUP 2026',
                  style: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: kTextGrey,
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(height: h * 0.005),

                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: kPrimary,
                    ),
                    children: [
                      TextSpan(text: 'India '),
                      TextSpan(
                        text: 'vs ',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w400,
                          color: kTextDark,
                          fontSize: 22,
                        ),
                      ),
                      TextSpan(text: 'Australia'),
                    ],
                  ),
                ),
                SizedBox(height: h * 0.005),

                const Text(
                  'Melbourne Cricket Ground ( MCG )  |  Final  |  15 Oct 2026',
                  style: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: 11.5,
                    fontWeight: FontWeight.w400,
                    color: kTextGrey,
                  ),
                ),

                SizedBox(height: h * 0.02),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.share_outlined,
                            size: 16, color: kTextDark),
                        label: const Text(
                          'Share',
                          style: TextStyle(
                            fontFamily: 'Lato',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: kTextDark,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Color(0xFFCCCCCC)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding: EdgeInsets.symmetric(
                            vertical: h * 0.012,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: w * 0.03),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.download_outlined,
                            size: 16, color: Colors.white),
                        label: const Text(
                          'Export PDF',
                          style: TextStyle(
                            fontFamily: 'Lato',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimary,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                          padding: EdgeInsets.symmetric(
                            vertical: h * 0.012,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: h * 0.03),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _selectedTab = 0),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * 0.01,
                              vertical: h * 0.012,
                            ),
                            child: Text(
                              'BASIC FILTER',
                              style: TextStyle(
                                fontFamily: 'Lato',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: _selectedTab == 0
                                    ? kPrimary
                                    : kTextGrey,
                              ),
                            ),
                          ),
                          Container(
                            height: 2.5,
                            width: w * 0.22,
                            color: _selectedTab == 0
                                ? kPrimary
                                : Colors.transparent,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: w * 0.04),
                    GestureDetector(
                      onTap: () => setState(() => _selectedTab = 1),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: w * 0.01,
                              vertical: h * 0.012,
                            ),
                            child: Text(
                              'ADVANCED FILTER',
                              style: TextStyle(
                                fontFamily: 'Lato',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: _selectedTab == 1
                                    ? kPrimary
                                    : kTextGrey,
                              ),
                            ),
                          ),
                          Container(
                            height: 2.5,
                            width: w * 0.3,
                            color: _selectedTab == 1
                                ? kPrimary
                                : Colors.transparent,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                Container(height: 1, color: const Color(0xFFE0E0E0)),

                SizedBox(height: h * 0.025),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildColumn('Batter', _batters, w, h)),
                    SizedBox(width: w * 0.03),
                    Expanded(child: _buildColumn('Bowler', _bowlers, w, h)),
                  ],
                ),

                SizedBox(height: h * 0.2),

                GestureDetector(
                  onTap: () => setState(() => _showMore = !_showMore),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: h * 0.02),
                    decoration: BoxDecoration(
                      color: const Color(0xB0FFFFFF),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xAEFFFFFF)),
                    ),
                    child: Center(
                      child: Text(
                        _showMore
                            ? 'SHOW LESS FILTERS'
                            : 'SHOW MORE FILTERS',
                        style: const TextStyle(
                          fontFamily: 'Lato',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: kTextDark,
                        ),
                      ),
                    ),
                  ),
                ),

                if (_showMore) SizedBox(height: h * 0.4),

                SizedBox(height: h * 0.04),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildColumn(String title, Map<String, bool> data, double w, double h) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
        SizedBox(height: h * 0.01),
        _buildSearchBox(h),
        SizedBox(height: h * 0.01),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE0E0E0)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: data.keys.map((name) {
              return Row(
                children: [
                  Checkbox(
                    value: data[name],
                    onChanged: (val) =>
                        setState(() => data[name] = val!),
                  ),
                  Expanded(child: Text(name)),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBox(double h) {
    return Container(
      height: h * 0.045,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: 'Search',
          border: InputBorder.none,
        ),
      ),
    );
  }
}