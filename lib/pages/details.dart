import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final int counterValue;
  const DetailScreen({super.key, required this.counterValue});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Details'),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Received counter value',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
          Text(widget.counterValue.toString(),style: TextStyle(fontSize: 100,fontWeight: FontWeight.bold),),

          //----Elevated Back button using Navigator Pop------//
          Center(child: ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Back',style: TextStyle(fontSize: 18),))),
        ],
      ),
    );
  }
}
