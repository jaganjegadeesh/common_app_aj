import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '/theme/theme.dart';
import '/utils/utils.dart';

class DesktopSidebar extends StatefulWidget {
  final String selectedMenu;
  final ValueChanged<String> onMenuSelected;

  const DesktopSidebar({
    super.key,
    required this.selectedMenu,
    required this.onMenuSelected,
  });

  @override
  State<DesktopSidebar> createState() => _DesktopSidebarState();
}

class _DesktopSidebarState extends State<DesktopSidebar> {
  int expandedIndex = -1;

  @override
  void initState() {
    super.initState();
    _updateExpandedIndex();
  }

  @override
  void didUpdateWidget(covariant DesktopSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedMenu != widget.selectedMenu) {
      _updateExpandedIndex();
    }
  }

  void _updateExpandedIndex() {
    final menus = _getMenus();
    for (int i = 0; i < menus.length; i++) {
      if (menus[i].containsKey('children')) {
        if ((menus[i]['children'] as List<String>)
            .contains(widget.selectedMenu)) {
          setState(() {
            expandedIndex = i;
          });
          return;
        }
      }
    }
  }

  List<Map<String, dynamic>> _getMenus() {
    return [
      {'icon': Iconsax.home_2, 'title': 'Dashboard'},
      {
        'icon': Iconsax.user,
        'title': 'Users',
        'children': [
          'Role',
          'Designation',
          'Department',
          'Sub Department',
          'Employees',
          'Lead Source',
          'Lead Status',
          'Deal Status',
        ]
      },
      
      {'icon': Iconsax.graph, 'title': 'Leads'},
      {'icon': Iconsax.people, 'title': 'Clients'},
      {
        'icon': Iconsax.chart_2,
        'title': 'Performance',
        'children': ['Reports', 'Targets']
      },
      {
        'icon': Iconsax.briefcase,
        'title': 'HR',
        'children': ['Attendance', 'Payroll']
      },
      {
        'icon': Iconsax.task_square,
        'title': 'Work',
        'children': ['Tasks', 'Projects']
      },
      {
        'icon': Iconsax.money_3,
        'title': 'Finance',
        'children': ['Invoices', 'Payments']
      },
      {'icon': Iconsax.box, 'title': 'Products'},
      {'icon': Iconsax.shopping_bag, 'title': 'Orders'},
      {'icon': Iconsax.ticket, 'title': 'Tickets'},
      {'icon': Iconsax.calendar_1, 'title': 'Events'},
      {'icon': Iconsax.notification, 'title': 'Notice Board'},
      {'icon': Iconsax.book, 'title': 'Knowledge Base'},
      {'icon': Iconsax.setting_2, 'title': 'Settings'},
      {'icon': Iconsax.recovery_convert, 'title': 'Sync'},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menus = _getMenus();

    return Container(
      width: 240,
      color: AppColors.primary,
      child: ListView(
        children: [
          _buildLogo(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: menus.asMap().entries.map((entry) {
                int index = entry.key;
                var menu = entry.value;

                if (menu.containsKey('children')) {
                  bool isExpanded = expandedIndex == index;
                  return buildExpandableMenu(
                    icon: menu['icon'] as IconData,
                    title: menu['title'] as String,
                    expanded: isExpanded,
                    onToggle: () {
                      setState(() {
                        expandedIndex = isExpanded ? -1 : index;
                      });
                    },
                    children: menu['children'] as List<String>,
                  );
                } else {
                  return buildMenuItem(menu['icon'] as IconData,
                      menu['title'] as String, menu['trailing']);
                }
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return SizedBox(
      height: 80,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Image.asset(
            ImageAssets.logoTransparent,
            height: 40,
            color: AppColors.white,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Iconsax.buildings, size: 30, color: AppColors.white),
          ),
        ),
      ),
    );
  }

  Widget buildMenuItem(IconData icon, String title, Widget? trailing) {
    final bool isSelected = widget.selectedMenu == title;

    return ListTile(
      leading: Icon(icon, size: 20),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        widget.onMenuSelected(title);
        setState(() {
          expandedIndex = -1;
        });
      },
      selected: isSelected,
      selectedTileColor: AppColors.selectionTile,
      selectedColor: AppColors.lightText,
      iconColor: AppColors.lightTextSecondary,
      textColor: AppColors.lightTextSecondary,
      hoverColor: AppColors.hover,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
      horizontalTitleGap: 8,
      dense: true,
      trailing: trailing,
    );
  }

  Widget buildExpandableMenu({
    required IconData icon,
    required String title,
    required bool expanded,
    required VoidCallback onToggle,
    required List<String> children,
    Widget? leading,
  }) {
    final bool isChildSelected = children.contains(widget.selectedMenu);
    final bool isActive = expanded || isChildSelected;

    return Theme(
      data: Theme.of(context).copyWith(dividerColor: AppColors.transparent),
      child: ExpansionTile(
        leading: Icon(
          icon,
          size: 20,
          color: isActive ? AppColors.lightText : AppColors.lightTextSecondary,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color:
                isActive ? AppColors.lightText : AppColors.lightTextSecondary,
          ),
        ),
        trailing: Icon(
          expanded ? Iconsax.arrow_up_2 : Iconsax.arrow_down_1,
          size: 16,
          color: isActive ? AppColors.lightText : AppColors.lightTextSecondary,
        ),
        onExpansionChanged: (_) => onToggle(),
        initiallyExpanded: expanded,
        backgroundColor: AppColors.transparent,
        collapsedBackgroundColor: AppColors.transparent,
        childrenPadding: const EdgeInsets.only(bottom: 5),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: children.map((e) => _buildChildMenuItem(e)).toList(),
      ),
    );
  }

  Widget _buildChildMenuItem(String title) {
    final bool isSelected = widget.selectedMenu == title;
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      leading: Icon(
        Icons.circle,
        size: 8,
        color: isSelected ? AppColors.lightText : AppColors.lightTextSecondary,
      ),
      onTap: () {
        widget.onMenuSelected(title);
      },
      selected: isSelected,
      selectedTileColor: AppColors.selectionTile,
      selectedColor: AppColors.lightText,
      iconColor: AppColors.lightTextSecondary,
      textColor: AppColors.lightTextSecondary,
      hoverColor: AppColors.hover,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      contentPadding: const EdgeInsets.only(left: 48),
      dense: true,
    );
  }
}
