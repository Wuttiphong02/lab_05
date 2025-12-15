import 'package:flutter/material.dart';
import '../models/user_model.dart';

class HomeScreen extends StatefulWidget {
  final dynamic user;
  const HomeScreen({super.key, this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late User _user;

  @override
  void initState() {
    super.initState();
    _user = widget.user is User
        ? widget.user as User
        : const User(name: 'Guest', email: 'No email', phone: 'No phone');
  }

  Future<void> _openProfile() async {
    final updated = await Navigator.pushNamed(
      context,
      '/profile',
      arguments: _user,
    );
    if (updated is User) {
      setState(() => _user = updated);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('อัปเดตข้อมูลส่วนตัวแล้ว')));
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ยืนยันการออกจากระบบ'),
        content: const Text('คุณต้องการออกจากระบบใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'แก้ไขโปรไฟล์',
            onPressed: _openProfile,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _showLogoutDialog,
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundColor: Color(0xFF1A1A1A),
                child: Icon(Icons.person, size: 60),
              ),
              const SizedBox(height: 16),

              Text(
                'ยินดีต้อนรับ!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 12),

              Card(
                color: const Color(0xFF121212),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person),
                      title: const Text('ชื่อ'),
                      subtitle: Text(_user.name),
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.phone),
                      title: const Text('เบอร์โทร'),
                      subtitle: Text(_user.phone),
                    ),
                    const Divider(height: 0),
                    ListTile(
                      leading: const Icon(Icons.email),
                      title: const Text('อีเมล'),
                      subtitle: Text(_user.email),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _openProfile,
                  icon: const Icon(Icons.manage_accounts),
                  label: const Text('แก้ไขข้อมูลส่วนตัว'),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showLogoutDialog,
                  icon: const Icon(Icons.logout),
                  label: const Text('ออกจากระบบ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
