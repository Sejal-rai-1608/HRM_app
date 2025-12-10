import 'package:flutter/material.dart';
import 'package:smart_dial/model/menuitem.dart';
import 'profile_page.dart';
import 'document_page.dart';
import 'holidaylist_page.dart';
import 'request_leave_page.dart';
import 'view_attendence_page.dart';
import 'mark_attendence_page.dart';
import 'forgot_password_page.dart';

class HRMHomePage extends StatefulWidget {
  const HRMHomePage({super.key});

  @override
  State<HRMHomePage> createState() => _HRMHomePageState();
}

class _HRMHomePageState extends State<HRMHomePage> {
  int _currentIndex = 0;

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return HRMGridMenu(); // dashboard grid
      case 1:
        return const Center(child: Text('Menu page coming soon'));
      case 2:
        return const Center(
          child: Text('Owner page coming soon'),
        ); // profile screen
      default:
        return HRMGridMenu();
    }
  }

  String _buildTitle() {
    if (_currentIndex == 2) return 'Profile';
    return 'HRM Dashboard';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_buildTitle()), centerTitle: true),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.blue,
              child: const Icon(
                Icons.person,
                size: 16,
                color: Color(0xffFFFFFF),
              ),
            ),
            label: 'Owner',
          ),
        ],
      ),
    );
  }
}

/// ================== GRID MENU ==================

class HRMGridMenu extends StatelessWidget {
  HRMGridMenu({super.key});

  final List<MenuItemModel> items = [
    MenuItemModel('Profile', Icons.person, Colors.blueAccent),
    MenuItemModel('Mark Attendance', Icons.fingerprint, Colors.green),
    MenuItemModel('View Attendance', Icons.event, Colors.deepOrange),
    MenuItemModel('Request Leave', Icons.beach_access, Colors.purpleAccent),
    MenuItemModel('Documents', Icons.folder_open, Colors.redAccent),
    MenuItemModel('Holiday List', Icons.article_rounded, Colors.teal),
    MenuItemModel('Forgot Password', Icons.password, const Color.fromARGB(255, 173, 182, 44)),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return InkWell(
          onTap: () {
            if (item.title == 'Profile') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            } else if (item.title == 'Documents') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DocumentsPage()),
              );
            } else if (item.title == 'Holiday List') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HolidayListPage()),
              );
            } else if (item.title == 'Request Leave') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RequestLeavePage()),
              );
            } else if (item.title == 'View Attendance') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ViewAttendancePage()),
              );
            }else if (item.title == 'Forgot Password') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MarkAttendancePage()),
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 45, color: item.color),
                const SizedBox(height: 12),
                Text(
                  item.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
