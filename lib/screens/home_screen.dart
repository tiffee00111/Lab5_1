import 'package:flutter/material.dart';
import '../models/user_model.dart';
import 'profilepage.dart';

// --- จุดที่ 1: เปลี่ยนจาก StatelessWidget เป็น StatefulWidget ---
class HomeScreen extends StatefulWidget {
  final dynamic user;
  const HomeScreen({super.key, this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // --- จุดที่ 2: สร้างตัวแปรไว้เก็บข้อมูล User ในหน้านี้ ---
  late dynamic currentUser;

  @override
  void initState() {
    super.initState();
    currentUser = widget.user; // รับค่าเริ่มต้นจากหน้าที่ส่งมา
  }

  @override
  Widget build(BuildContext context) {
    // ดึงข้อมูลจาก currentUser แทน widget.user
    final userName = currentUser is User ? currentUser.name : 'Guest';
    final userEmail = currentUser is User ? currentUser.email : 'No email';

    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าหลัก'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _openProfile(context), // เรียกใช้ฟังก์ชันที่แก้ใหม่
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 60,
                backgroundColor: Colors.indigo,
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
              const SizedBox(height: 24),
              Text('ยินดีต้อนรับ!', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person, color: Colors.indigo),
                        title: const Text('ชื่อ'),
                        subtitle: Text(userName), // จะเปลี่ยนตามที่แก้ไข
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.email, color: Colors.indigo),
                        title: const Text('อีเมล'),
                        subtitle: Text(userEmail),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _openProfile(context), // เรียกใช้ฟังก์ชันที่แก้ใหม่
                  icon: const Icon(Icons.edit),
                  label: const Text('แก้ไขโปรไฟล์'),
                  // ... สไตล์ปุ่มคงเดิม ...
                ),
              ),
              // ... ปุ่ม Logout คงเดิม ...
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('ออกจากระบบ'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- จุดที่ 3: แก้ไขฟังก์ชัน _openProfile ให้รับค่ากลับมา ---
  Future<void> _openProfile(BuildContext context) async {
    // รอผลจากการไปหน้า ProfilePage
    final updatedUser = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfilePage(user: currentUser is User ? currentUser : null),
      ),
    );

    // ถ้ามีการส่งข้อมูล User กลับมา (ไม่ใช่การกด back เปล่าๆ)
    if (updatedUser != null && updatedUser is User) {
      setState(() {
        currentUser = updatedUser; // สั่งให้หน้าจอวาดใหม่ด้วยข้อมูลใหม่
      });
    }
  }

  void _showLogoutDialog(BuildContext context) {
     showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('ยืนยันการออกจากระบบ'),
        content: const Text('คุณต้องการออกจากระบบใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // ปิด Dialog
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // ปิด Dialog
              // กลับไปหน้า Login และล้าง stack ทั้งหมด
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false, // ลบทุก route ใน stack
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('ออกจากระบบ'),
          ),
        ],
      ),
    );
  }
}