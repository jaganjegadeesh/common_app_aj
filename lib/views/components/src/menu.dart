import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '/models/models.dart';
import '/services/services.dart';
import '/utils/utils.dart';
import '/views/views.dart';

class Menu extends StatefulWidget {
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();
}

class _MenuState extends State<Menu> {
  EmployeeModel? _employeeModel;
  final int _unreadCount = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _getUser();
  }

  Future<void> _getUser() async {
    setState(() => _isLoading = true);

    final (employee) = await Spdb.getUser();

    if (mounted) {
      setState(() {
        _employeeModel = employee;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: const Center(
          child: CircularProgressIndicator(color: Color(0xFF2E64C4)),
        ),
      );
    }

    if (_employeeModel == null) {
      return Scaffold(
        body: const Center(
          child: Text(
            "Could not load user data",
            style: TextStyle(color: Colors.black12),
          ),
        ),
      );
    }


    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E64C4),
        elevation: 0,
        title: const Text(
          "Menus",
          style: TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        children: [

          _buildDrawerItem(
            icon: Iconsax.home,
            text: 'Dashboard',
            onTap: () => Navigate.route(context, const Dashboard()),
          ),


          _buildDrawerItem(
            icon: Iconsax.message,
            text: 'Chats',
            trailing: _unreadCount > 0
                ? Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _unreadCount.toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : null,
            onTap: () => Navigate.route(
              context,
              Scaffold(
                appBar: AppBar(title: const Text("Messenger")),
                body: Container(),
                bottomNavigationBar: BottomBar(selectedIndex: 0,),
              ),
            ),
          ),
          _buildDrawerItem(
            icon: Iconsax.logout,
            text: 'Logout',
            iconColor: Colors.redAccent.shade100,
            textColor: Colors.redAccent.shade100,
            onTap: () => logout(context),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }


  // === Drawer Item ===
  Widget _buildDrawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Widget? trailing,
    Color iconColor = Colors.black,
    Color textColor = Colors.black,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0),
      leading: Icon(icon, color: iconColor, size: 22),
      title: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
