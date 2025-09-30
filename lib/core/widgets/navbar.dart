import 'package:flutter/material.dart';
import 'package:app/core/widgets/navitem.dart';

class Navbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const Navbar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        NavItem(
          selected: currentIndex == 0,
          icon: Icons.home_outlined,
          selectedIcon: Icons.home,
          label: 'Home',
          onTap: () => onTap(0),
        ),
        NavItem(
          selected: currentIndex == 1,
          icon: Icons.dashboard_outlined,
          selectedIcon: Icons.dashboard,
          label: 'Group',
          onTap: () => onTap(1),
        ),
        NavItem(
          selected: currentIndex == 2,
          icon: Icons.timer_outlined,
          selectedIcon: Icons.timer,
          label: 'Focus',
          onTap: () => onTap(2),
        ),
        NavItem(
          selected: currentIndex == 3,
          icon: Icons.person_outlined,
          selectedIcon: Icons.person,
          label: 'User',
          onTap: () => onTap(3),
        ),
      ],
    );
  }
}