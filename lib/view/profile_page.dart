import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:smart_dial/view/current_employement_page.dart';
import 'updated_profile_page.dart';
import 'attendence_detail_page.dart';
import 'bank_detail_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2F6DF6),
        elevation: 0,
        leading: const BackButton(color: Color(0xffFFFFFF)),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Color(0xffFFFFFF),
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // TOP PROFILE SECTION
          Container(
            color: Color(0xffFFFFFF),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Stack(
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: Color(0xFFE8F0FF),
                      child: ClipOval(
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Image.asset(
                            'assets/images/user_profile.png',
                            height: 100,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),

                    // EDIT PEN → OPEN BOTTOM SHEET
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: GestureDetector(
                        onTap: () => _openUploadSheet(context),
                        child: CircleAvatar(
                          radius: 14,
                          backgroundColor: Colors.blue,
                          child: const Icon(
                            Icons.edit,
                            size: 14,
                            color: Color(0xffFFFFFF),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(width: 16),

                // NAME • NUMBER • DESIGNATION
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sejal Rai',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '+91 9156046848',
                      style: TextStyle(
                        color: Color.fromARGB(255, 48, 42, 42),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'ADMIN',
                      style: TextStyle(
                        color: Color.fromARGB(255, 120, 118, 118),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // MENU CARD LIST
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              color: Color(0xffFFFFFF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              elevation: 2,
              child: Column(
                children: [
                  ProfileTile(
                    svgPath: 'assets/images/user.svg',
                    title: 'Personal Details',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const UpdateProfilePage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),

                  ProfileTile(
                    svgPath: 'assets/images/briefcase-01.svg',
                    title: 'Current Employment',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CurrentEmploymentPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),

                  ProfileTile(
                    svgPath: 'assets/images/calendar-check-02.svg',
                    title: 'Attendance Details',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AttendenceDetailPage(),
                        ),
                      );
                    },
                  ),
                  const Divider(height: 1),

                  ProfileTile(
                    svgPath: 'assets/images/bank.svg',
                    title: 'Bank Details',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => BankDetailsPage()),
                      );
                    },
                  ),
                  const Divider(height: 1),

                  ProfileTile(
                    svgPath: 'assets/images/user_permission.png',
                    title: 'User Permission',
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 15),
              child: Container(color: Color(0xffFFFFFF), height: 150),
            ),
          ),
        ],
      ),
    );
  }

  void _openUploadSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return SafeArea(
          top: false,
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Header
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Upload Profile Photo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: SvgPicture.asset(
                          'assets/images/image-plus.svg',
                          width: 24,
                          height: 24,
                        ),
                        title: const Text('Gallery'),
                        trailing: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => Navigator.pop(context),
                      ),
                      const Divider(height: 1),

                      ListTile(
                        leading: SvgPicture.asset(
                          'assets/images/camera-plus.svg',
                          width: 24,
                          height: 24,
                        ),
                        title: const Text('Camera'),
                        trailing: const Icon(Icons.keyboard_arrow_right),
                        onTap: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ProfileTile extends StatelessWidget {
  final String svgPath;
  final String title;
  final VoidCallback? onTap;

  const ProfileTile({
    super.key,
    required this.svgPath,
    required this.title,
    this.onTap,
  });

  bool get isSvg => svgPath.toLowerCase().endsWith('.svg');
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: isSvg
          ? SvgPicture.asset(
              svgPath,
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                Color(0xFF2F6DF6),
                BlendMode.srcIn,
              ),
            )
          : Image.asset(
              svgPath,
              width: 22,
              height: 22,
              color: const Color(0xFF2F6DF6),
            ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
