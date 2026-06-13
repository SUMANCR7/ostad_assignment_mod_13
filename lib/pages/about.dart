import 'package:flutter/material.dart';

class About extends StatefulWidget {
  const About({super.key});
  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        //-------This is simple about page for Welcome-----------//
        children: [
          Center(child: Text('Welcome',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),)),
        ],
      ),
    );
  }
}
