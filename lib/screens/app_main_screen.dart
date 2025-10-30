import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:videos_con/screens/home_screen.dart';
import 'package:videos_con/screens/profile_screen.dart';
class AppMainScreen extends StatefulWidget {
  const AppMainScreen({super.key});

  @override
  State<AppMainScreen> createState() => _AppMainScreenState();
}

class _AppMainScreenState extends State<AppMainScreen> {
  int currentIndex=0;
  final List<Widget> Pages=[
    HomeScreen(),
    Center(child: Text('Chats'),),
    Center(child: Text('Settings'),),
    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: Colors.white,
       body: Pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: Colors.black,
          selectedItemColor: Colors.blue,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          currentIndex:currentIndex ,

         onTap:(index)=>setState(()=> currentIndex=index),
          items: [
        BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.house),label: "Home"),
        BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.solidMessage),label: "Chat"),
        BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.gear),label: "Settings"),
        BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.solidUser),label: "Profile"),
      ]),
    );
  }
}
