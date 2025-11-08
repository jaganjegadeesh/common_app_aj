// ignore_for_file: non_constant_identifier_names

import 'package:common_app/theme/theme.dart';
import 'package:common_app/views/views.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:common_app/utils/utils.dart';

class BottomBar extends StatefulWidget {
  final int selectedIndex;
  const BottomBar({super.key, required this.selectedIndex});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 0;

  final List<String> _titles = ["Messenger", "Feed", "Tasks", "Menu"];
  final List<IconData> _icons = [
    Icons.chat_bubble_outline,
    Icons.article_outlined,
    Icons.check_circle_outline,
    Icons.grid_view_rounded,
  ];
  
  get ChatService => null;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex;
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) return;

    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        
        break;

      case 1:
        break;

      case 2:
        break;

      case 3:
        Navigate.route(context, const Menu());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _selectedIndex,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
      onTap: _onItemTapped,
      items: List.generate(_titles.length, (index) {
        if (index == 0) {
          return BottomNavigationBarItem(
            icon: ValueListenableBuilder<int>(
              valueListenable: ChatService.unviewedCount(),
              builder: (context, count, _) {
                return badges.Badge(
                  showBadge: count > 0,
                  position: badges.BadgePosition.topEnd(top: -8, end: -10),
                  badgeStyle: const badges.BadgeStyle(
                    badgeColor: AppColors.primary,
                    padding: EdgeInsets.all(6),
                  ),
                  badgeContent: Text(
                    "$count",
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 8,
                        ),
                  ),
                  child: Icon(_icons[index]),
                );
              },
            ),
            label: _titles[index],
          );
        } else {
          return BottomNavigationBarItem(
            icon: Icon(_icons[index]),
            label: _titles[index],
          );
        }
      }),
    );
  }
}
