import 'package:flutter/material.dart';
import 'package:ostad_assignment_mod_13/pages/details.dart';
import 'package:ostad_assignment_mod_13/pages/about.dart';
import 'counter.dart';

class Assign_Parent extends StatefulWidget {
  const Assign_Parent({super.key});

  @override
  State<Assign_Parent> createState() => _Assign_ParentState();
}

class _Assign_ParentState extends State<Assign_Parent> {
  int selectedIndex = 0;

  //-------Other pages for Bottom Navigation Bar------//
  List<Widget> screens=[
    //----This is other pages class Name-----//
    Counter_Value(),
    About(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],

      //--------------Bottom Navigation Slot----------------------//
      bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (int index){
            selectedIndex = index;
            setState(() {});
          },
          destinations: [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.info), label: 'About'),
      ]),
    );
  }
}
