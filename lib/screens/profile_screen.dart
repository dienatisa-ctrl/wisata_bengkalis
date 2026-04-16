import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
// Pastikan path import LoginScreen ini sudah sesuai dengan struktur folder Anda
import 'package:wisata_bengkalis/screens/login_screen.dart'; 

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _imageFile;

  // --- LOGIC: PICK IMAGE ---
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        setState(() {
          _imageFile = File(image.path);
        });

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Foto profil berhasil diperbarui!")),
        );
      }
    } catch (e) {
      debugPrint("Error saat memilih foto: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- SECTION 1: HEADER & PROFILE PICTURE ---
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 60.h, bottom: 30.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30.r),
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 50.r,
                        backgroundColor: Colors.blueAccent.withOpacity(0.1),
                        backgroundImage: const NetworkImage(
                          "https://ui-avatars.com/api/?name=dien+atisa",
                        ),
                        foregroundImage: _imageFile != null 
                            ? FileImage(_imageFile!) 
                            : null,
                      ),
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          padding: EdgeInsets.all(5.w),
                          decoration: const BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    "Dien Atisa",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "dienatisa@gmail.com",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 25.h),

            // --- SECTION 2: MENU ITEMS ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Akun", 
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10.h),
                  
                  _buildMenuItem(
                    context, 
                    Icons.person_outline, 
                    "Informasi Pribadi", 
                    const DetailPage(title: "Informasi Pribadi"),
                  ),
                  _buildMenuItem(
                    context, 
                    Icons.notifications_none, 
                    "Notifikasi", 
                    const DetailPage(title: "Notifikasi"),
                  ),
                  _buildMenuItem(
                    context, 
                    Icons.security, 
                    "Keamanan", 
                    const DetailPage(title: "Keamanan"),
                  ),
                  
                  SizedBox(height: 20.h),
                  Text(
                    "Lainnya", 
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10.h),
                  
                  _buildMenuItem(
                    context, 
                    Icons.help_outline, 
                    "Pusat Bantuan", 
                    const DetailPage(title: "Pusat Bantuan"),
                  ),
                  _buildMenuItem(
                    context, 
                    Icons.info_outline, 
                    "Tentang Aplikasi", 
                    const DetailPage(title: "Tentang Aplikasi"),
                  ),
                  
                  SizedBox(height: 10.h),
                  
                  // --- TOMBOL KELUAR (YANG DIPERBARUI) ---
                  ListTile(
                    onTap: () => _showLogoutDialog(context),
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: const Icon(Icons.logout, color: Colors.red),
                    ),
                    title: Text(
                      "Keluar",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 100.h), 
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildMenuItem(BuildContext context, IconData icon, String title, Widget targetPage) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(
          title,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          Navigator.push(
            context, 
            MaterialPageRoute(builder: (context) => targetPage),
          );
        },
      ),
    );
  }

  // --- LOGIC DIALOG KELUAR (YANG DIPERBARUI) ---
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        title: const Text("Keluar"),
        content: const Text("Apakah Anda yakin ingin keluar dari aplikasi?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), 
            child: const Text("Batal"),
          ),
          TextButton(
            onPressed: () {
              // Navigasi ke Login dan hapus semua stack halaman sebelumnya
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
            child: const Text(
              "Ya, Keluar", 
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

// --- HALAMAN DETAIL ---
class DetailPage extends StatelessWidget {
  final String title;
  const DetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: Text("Halaman $title sedang dikembangkan"),
      ),
    );
  }
}