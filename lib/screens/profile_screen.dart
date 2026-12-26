import 'package:flutter/material.dart';
import '../widgets/profile_tabs.dart';
import '../widgets/top_bar.dart';
import 'tabs/general_tab.dart';
import 'tabs/statistics_tab.dart';
import 'tabs/withdraw_tab.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TopBar(
              onBalanceTap: () => _showSnack('Баланс: +120 ₽'),
              onStatusTap: () => _showSnack('Статус: Работаю'),
              onMoreTap: () => _showSnack('Меню'),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Профиль',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ProfileTabs(
              selectedIndex: _selectedTab,
              onTabChanged: (index) => setState(() => _selectedTab = index),
            ),
            Expanded(
              child: IndexedStack(
                index: _selectedTab,
                children: const [
                  GeneralTab(),
                  WithdrawTab(),
                  StatisticsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}