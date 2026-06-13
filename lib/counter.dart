import 'package:flutter/material.dart';
import 'package:ostad_assignment_mod_13/pages/details.dart';

class Counter_Value extends StatefulWidget {
  const Counter_Value({super.key});
  @override
  State<Counter_Value> createState() => _Counter_ValueState();
}
class _Counter_ValueState extends State<Counter_Value> {
  int number = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
  title: Text('Home'),
),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter Value',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            Center(child: Text(number.toString(),style: TextStyle(fontSize: 100,fontWeight: FontWeight.bold),)),

          SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                //-------Increment Button with setState----------//
                ElevatedButton(onPressed: (){
                  setState(() {
                    number++;
                  });
                  }, child: Text('Increment',style: TextStyle(fontSize: 18),)),


                //--------Open Details Button with Navigator push Conntectd DetailScreen Page--------//
                ElevatedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailScreen(counterValue: number,)));

                  }, child: Text('Open Details',style: TextStyle(fontSize: 18),)),
              ],
            )
          ],
        ),
      ),

    );
  }
}
