import 'package:flutter/material.dart';
import 'package:ostad_assignment_mod_13/pages/about.dart';


import 'assignment_parent.dart';
import 'counter.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
//debugShowCheckedModeBanner: false,

      title: 'Flutter 16',
      //home: Counter_Value(),

      initialRoute: '/Parent',

   routes: {
        '/Parent' : (context) => Assign_Parent(),
         '/Counter_Value' : (context) => Counter_Value(),
         '/welcome' : (context) => About(),

   },
    );
  }
}