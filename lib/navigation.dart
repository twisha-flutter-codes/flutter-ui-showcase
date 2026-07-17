import 'package:flutter/material.dart';
import 'package:smart_dsa_app/profile.dart';

import 'dsa.dart';
import 'flutter.dart';
import 'home.dart';


  class navigation extends StatefulWidget {
    const navigation({super.key});

    @override
    State<navigation> createState() => _navigationState();
  }

  class _navigationState extends State<navigation> {
    int selectedIndex = 0;

    void onTap(int index) {
      setState(() {
        selectedIndex = index;
      });
    }

    static List<Widget> screens = <Widget>[
      home(),
      flutter(),
      dsa(),
      profile()
    ];

    @override
    Widget build(BuildContext context) {
      return Scaffold(body:
      screens.elementAt(selectedIndex),
          /////----------Navigation Bar----------//////
      bottomNavigationBar: Container(
      decoration: BoxDecoration(border: Border(top:BorderSide(color: Colors.
          grey, width: 1))),
      child : BottomNavigationBar(
      items: <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon: Icon(Icons.home_sharp),label: "Home"),
        BottomNavigationBarItem(icon: Image.asset("assets/icons/flutter-logo.png",width:15,height: 15),label: "Flutter"),
        BottomNavigationBarItem(icon: Icon(Icons.data_object),label: "DSA"),
        BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile")
      ],
      selectedItemColor: Colors.blueGrey,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      showSelectedLabels: true,
      currentIndex: selectedIndex,
      onTap: onTap,
      iconSize: 15,
      type: BottomNavigationBarType.fixed
      ))
      );
    }
  }