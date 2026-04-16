import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dashboard_screen.dart';
import 'search_screen.dart';
import 'add_destination_screen.dart';
import 'profile_screen.dart';
import 'travel_list_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const SearchScreen(),
    const TravelListScreen(),
    const ProfileScreen(),
    const AddDestinationScreen(), // Index ke-4 adalah halaman tambah
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Konten akan berubah sesuai index, navigasi bawah tetap diam di tempat
      body: _screens[_selectedIndex], 
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // PERBAIKAN: Jangan push halaman baru, tapi ganti index ke halaman tambah (index 4)
          setState(() {
            _selectedIndex = 4; 
          });
        },
        backgroundColor: Colors.blueAccent,
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10.r,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomAppBar( // Menggunakan BottomAppBar agar cocok dengan centerDocked
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          clipBehavior: Clip.antiAlias,
          child: BottomNavigationBar(
            currentIndex: _selectedIndex > 3 ? 0 : _selectedIndex, // Reset highligt jika di hal tambah
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.blueAccent,
            unselectedItemColor: Colors.grey,
            backgroundColor: Colors.white,
            elevation: 0, // Matikan elevasi bawaan agar menyatu dengan BottomAppBar
            selectedLabelStyle: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: TextStyle(fontSize: 12.sp),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Pencarian',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list_alt), 
                label: 'List',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}