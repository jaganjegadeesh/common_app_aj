import 'dart:async';
import 'package:flutter/material.dart';
import '/theme/theme.dart';
import '/utils/utils.dart';
import '/views/views.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late Future _future;

  @override
  void initState() {
    _future = _init();
    super.initState();
  }

  Future<void> _init() async {
  }

  String _selectedMenu = 'Dashboard';

  void _onMenuItemSelected(String title) async {
    setState(() {
      _selectedMenu = title;
    });

    if (_selectedMenu == 'Sync') {
      futureLoading(context);
      // await CacheService.syncAllCollections();
      Navigator.pop(context);
    }
  }

  Widget _buildMainContent() {
    switch (_selectedMenu) {
      case 'Dashboard':
        return const Dashboard();
      
      default:
        return Center(
          child: Text(
            "Content for $_selectedMenu",
            style: const TextStyle(fontSize: 24),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsMobile) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Messenger"),
        ),
        body: FutureBuilder(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const WaitingLoading();
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: AppColors.danger),
                ),
              );
            }
            return _buildMainContent();
          },
        ),
        bottomNavigationBar: BottomBar(selectedIndex : 0),
      );
    } else {
      return Scaffold(
          body: FutureBuilder(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const WaitingLoading();
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: AppColors.danger),
              ),
            );
          }
          return Row(
            children: [
              Container(
                width: 230,
                color: const Color(0xFFf8f9fa),
                child: DesktopSidebar(
                  selectedMenu: _selectedMenu,
                  onMenuSelected: _onMenuItemSelected,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Header(selectedMenu: _selectedMenu),
                    Expanded(child: _buildMainContent()),
                  ],
                ),
              ),
            ],
          );
        },
      ));
    }
  }
}
