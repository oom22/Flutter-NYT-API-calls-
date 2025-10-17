import 'package:flutter/material.dart';
import 'package:news_project/features/navigation/controller/navigation_controller.dart';

class NavigationScreenState extends StatefulWidget {
  @override
  State<NavigationScreenState> createState() => _nameState();
}

class _nameState extends State<NavigationScreenState> {
  NavigationController controller = NavigationController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: controller.index,
        onTap: (index) {
          controller.index = index;
          setState(() {});
        },
        selectedItemColor: Color(0xFF01565D),
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.share), label: 'shared'),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: "mailed"),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "favorites"),
        ],
      ),
      body: controller.pages[controller.index],
    );
  }
}
