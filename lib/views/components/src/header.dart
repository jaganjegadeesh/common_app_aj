import 'package:flutter/material.dart';
import '/views/views.dart';
import '/theme/theme.dart';

class Header extends StatefulWidget {
  final String selectedMenu;
  const Header({super.key, required this.selectedMenu});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      color: AppColors.white,
      child: Row(
        children: [
          const Row(
            crossAxisAlignment:
                CrossAxisAlignment.center, // better vertical alignment
            children: [
              Text(
                "Dashboard",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              const Text(
                "Setup Progress",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 100,
                child: LinearProgressIndicator(
                  value: 5 / 6,
                  backgroundColor: Colors.grey.shade200,
                  color: AppColors.orange,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(width: 8),
              const Text("5/6"),
            ],
          ),
          const SizedBox(width: 40),
          Row(
            children: [
              _iconButton(Icons.search, Colors.green, () {}, 'Search'),
              _iconButton(
                  Icons.chat_bubble_outline, AppColors.blue, () {}, 'Chat'),
              _iconButton(Icons.access_time, Colors.teal, () {}, 'Time'),
              _iconButton(Icons.add_circle_outline, Colors.deepPurple, () {},
                  'Add New'),
              Stack(
                children: [
                  _iconButton(Icons.notifications_outlined, Colors.red, () {},
                      'Notifications'),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '5',
                        style: TextStyle(color: AppColors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
              _iconButton(Icons.power_settings_new, Colors.orange,
                  () => logout(context), 'Logout'),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _iconButton(
      IconData icon, Color color, VoidCallback onPressed, String tooltip) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          tooltip: tooltip,
          icon: Icon(icon, color: color),
          onPressed: onPressed,
          splashRadius: 20,
          iconSize: 20,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ),
    );
  }
}
