import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../screens/search_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';

class ZenmindsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ZenmindsAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {

    // ✅ MediaQuery
    double w = MediaQuery.of(context).size.width;
    double h = MediaQuery.of(context).size.height;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,

      title: Padding(
        padding: EdgeInsets.only(left: w * 0.04),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            // ── Logo
            Container(
              width: w * 0.08,
              height: w * 0.08,
              decoration: BoxDecoration(
                color: kPrimary,
                borderRadius: BorderRadius.circular(w * 0.04),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.017,
                vertical: h * 0.008,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: w * 0.009,
                    height: h * 0.007,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Container(
                    width: w * 0.009,
                    height: h * 0.012,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Container(
                    width: w * 0.009,
                    height: h * 0.018,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(width: w * 0.02),

            // ── Brand name
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Zenminds',
                  style: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: w * 0.035,
                    fontWeight: FontWeight.w800,
                    color: kTextDark,
                    height: 1.1,
                  ),
                ),
                Text(
                  'Solutions',
                  style: TextStyle(
                    fontFamily: 'Lato',
                    fontSize: w * 0.028,
                    fontWeight: FontWeight.w400,
                    color: kTextGrey,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      actions: [

        // ── Search
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SearchScreen()),
          ),
          icon: Icon(
            Icons.search,
            color: kTextDark,
            size: w * 0.055,
          ),
        ),

        // ── Notifications
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NotificationScreen()),
          ),
          icon: Icon(
            Icons.notifications_outlined,
            color: kTextDark,
            size: w * 0.055,
          ),
        ),

        // ── Profile
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              right: w * 0.04,
              left: w * 0.01,
            ),
            child: CircleAvatar(
              radius: w * 0.045,
              backgroundColor: kPrimary.withOpacity(0.15),
              child: Icon(
                Icons.person,
                color: kPrimary,
                size: w * 0.05,
              ),
            ),
          ),
        ),
      ],
    );
  }
}