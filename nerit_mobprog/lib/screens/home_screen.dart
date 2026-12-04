import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isNotificationScreen = _selectedIndex == 1;
    final isProfileScreen = _selectedIndex == 2;

    return Scaffold(
      appBar: AppBar(
        shadowColor: WD_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomText(
          text: isNotificationScreen
              ? 'Notifications'
              : isProfileScreen
              ? 'Profile'
              : 'Wanderdust',
          fontSize: ScreenUtil().setSp(25),
          color: _selectedIndex == 0 ? WD_PRIMARY : Colors.black,
          fontFamily: 'Klavika',
        ),
      ),
      body: _selectedIndex == 1
          ? const NotificationScreen()
          : _selectedIndex == 2
          ? const ProfileScreen()
          : const NewsFeedScreen(),
      bottomNavigationBar: BottomNavigationBar(
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: WD_PRIMARY,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
  }
}
