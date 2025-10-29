import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String userName = '';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('user_name') ?? 'Guest User';
      userEmail = prefs.getString('user_email') ?? 'guest@example.com';
    });
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).size;
    final padding = media.width * 0.06;

    return Scaffold(
      backgroundColor: Colors.pink[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: padding, vertical: padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pinkAccent.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: const CircleAvatar(
                  radius: 65,
                  backgroundImage: AssetImage('assets/images/profile.jpg'),
                ),
              ),
              SizedBox(height: media.height * 0.03),

              // Nama
              Text(
                userName,
                style: TextStyle(
                  fontSize: media.width * 0.065,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent.shade700,
                ),
              ),
              SizedBox(height: media.height * 0.005),

              // Email
              Text(
                userEmail,
                style: TextStyle(
                  fontSize: media.width * 0.045,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: media.height * 0.04),

              // Card informasi (biarkan tetap sama)
              Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 4,
                child: Padding(
                  padding: EdgeInsets.all(padding),
                  child: Column(
                    children: const [
                      Row(
                        children: [
                          Icon(Icons.cake, color: Colors.pinkAccent),
                          SizedBox(width: 10),
                          Text(
                            'Favorite Donut: Strawberry',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.calendar_today, color: Colors.pinkAccent),
                          SizedBox(width: 10),
                          Text(
                            'Member Since: 2025',
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: media.height * 0.04),

              // Tombol Edit Profil & Logout (biarkan sama aja)
              SizedBox(
                width: double.infinity,
                height: media.height * 0.065,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.edit, color: Colors.white),
                  label: const Text(
                    'Edit Profil',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Colors.pinkAccent,
                        content: Text('Fitur Edit Profil masih coming soon 💅'),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: media.height * 0.02),

              SizedBox(
                width: double.infinity,
                height: media.height * 0.065,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text(
                    'Logout',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 4,
                  ),
                  onPressed: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.clear(); // hapus semua data user
                    SystemNavigator.pop(); // keluar dari aplikasi
                  },
                ),
              ),
              SizedBox(height: media.height * 0.04),

              Text(
                '👩‍🍳 Ini halaman profil kamu!\nAtur akun & lihat info member di sini.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: media.width * 0.045,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
