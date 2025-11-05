import 'package:flutter/material.dart';
import 'package:studyflow/common/extensions/responsive_extension.dart';

class BottomNavItem {
  final IconData icon;
  final String label;
  final int index;

  BottomNavItem({
    required this.icon,
    required this.label,
    required this.index,
  });
}

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTabChanged;
  final List<BottomNavItem> items;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTabChanged,
    required this.items,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;

    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTabChanged,
      backgroundColor: backgroundColor ?? Theme.of(context).bottomNavigationBarTheme.backgroundColor,
      selectedItemColor: selectedColor ?? Theme.of(context).bottomNavigationBarTheme.selectedItemColor,
      unselectedItemColor: unselectedColor ?? Theme.of(context).bottomNavigationBarTheme.unselectedItemColor,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      showUnselectedLabels: !isMobile, // Mostrar labels en tablet/desktop
      iconSize: context.responsiveFontSize(24, 28, 32),
      items: items
          .map(
            (item) => BottomNavigationBarItem(
              icon: Icon(item.icon),
              label: item.label,
            ),
          )
          .toList(),
    );
  }
}