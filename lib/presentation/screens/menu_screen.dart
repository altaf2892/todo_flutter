
import 'package:flutter/material.dart';
import 'package:todo/presentation/screens/more_apps_screen.dart';
import 'package:todo/presentation/screens/notes_screen.dart';
import 'package:todo/presentation/screens/rate_us_screen.dart';
import 'package:todo/presentation/screens/settings_screen.dart';
import 'package:todo/presentation/utils/colors.dart';
import 'package:todo/presentation/utils/strings.dart';

class MenuScreen extends StatefulWidget {
  final Function(Widget) onPageChanged;

  const MenuScreen({super.key, required this.onPageChanged});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedMenuIndex = 0;

  final List<Widget> _menuPages = [
    const NotesScreen(),
    const SettingsScreen(),
    const RateUsScreen(),
    const MoreAppsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMenuItem(0, AppStrings.home, Icons.home),
          _buildMenuItem(1, AppStrings.settings, Icons.settings),
          _buildMenuItem(2, AppStrings.rateUs, Icons.star),
          _buildMenuItem(3, AppStrings.moreApps, Icons.apps),
        ],
      ),
    );
  }

  Widget _buildMenuItem(int index, String title, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: _selectedMenuIndex == index ? AppColors.primary : AppColors.black),
      title: Text(
        title,
        style: TextStyle(
          color: _selectedMenuIndex == index ? AppColors.primary : AppColors.black,
          fontWeight: _selectedMenuIndex == index ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () {
        setState(() {
          _selectedMenuIndex = index;
        });
        widget.onPageChanged(_menuPages[index]);
      },
    );
  }
}
