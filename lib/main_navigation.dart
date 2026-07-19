import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/login_screen.dart';

class MainNavigation extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String phoneNumber;
  final bool isLogin;

  const MainNavigation({
    super.key,
    this.userName = 'User',
    this.userEmail = 'user@example.com',
    this.phoneNumber = 'Not provided',
    this.isLogin = false,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int currentIndex = 0;

  List<Widget> get pages => [
        HomeScreen(
          userName: widget.userName,
          userEmail: widget.userEmail,
          phoneNumber: widget.phoneNumber,
          isLogin: widget.isLogin,
        ),
        ProfileScreen(
          userName: widget.userName,
          userEmail: widget.userEmail,
          phoneNumber: widget.phoneNumber,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              ),
            );
          } else {
            setState(() {
              currentIndex = index;
            });
          }
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.logout),
            label: "Logout",
          ),
        ],
      ),
    );
  }
}