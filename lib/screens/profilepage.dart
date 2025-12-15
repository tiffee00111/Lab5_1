import 'package:flutter/material.dart';
import '../models/user_model.dart'; // ตรวจสอบว่า path ตรงกับ project ของคุณ

class ProfilePage extends StatefulWidget {
  final User? user; // รับข้อมูล User มาจากหน้า Home

  const ProfilePage({super.key, this.user});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // สร้าง Controller สำหรับช่องกรอกข้อมูล
  late TextEditingController _nameController;
  late TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    // นำข้อมูล User เดิมมาใส่ในช่องกรอก (ถ้าไม่มีให้ว่างไว้)
    _nameController = TextEditingController(text: widget.user?.name ?? '');
    _emailController = TextEditingController(text: widget.user?.email ?? '');
  }

  @override
  void dispose() {
    // ลบ controller เมื่อเลิกใช้งานเพื่อประหยัดหน่วยความจำ
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    // 1. สร้าง Object User ใหม่จากข้อมูลในช่องกรอก
    final updatedUser = User(
      name: _nameController.text,
      email: _emailController.text,
      // ใส่ field อื่นๆ ตามที่ model User ของคุณมี เช่น password: widget.user?.password
    );

    // 2. ส่งข้อมูล User ใหม่กลับไปที่หน้า Home พร้อมกับปิดหน้านี้
    Navigator.pop(context, updatedUser);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('แก้ไขโปรไฟล์'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // รูปโปรไฟล์ (แสดงเฉยๆ)
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.indigo,
              child: Icon(Icons.edit, size: 40, color: Colors.white),
            ),
            const SizedBox(height: 32),

            // ช่องกรอกชื่อ
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'ชื่อ-นามสกุล',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),

            // ช่องกรอกอีเมล
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'อีเมล',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 32),

            // ปุ่มบันทึก
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _saveProfile, // เรียกฟังก์ชันบันทึก
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                child: const Text('บันทึกการแก้ไข', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}