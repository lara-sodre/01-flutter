import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(Appiadas());
}

class Appiadas extends StatelessWidget {
  const Appiadas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: MyHomePage(),
    );
  }
}



class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final List<String> _jokes = [
    "Piada 1",
    "Piada 2",
    "Piada 3",
    "Piada 4"
  ];

  String _jokerSelected = "Aqui será exibida a piada";

  void _tellJoker(){

    setState(() {
      
      var numberSelected = Random().nextInt(_jokes.length);
      _jokerSelected = _jokes[numberSelected];
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(

      //appBar: AppBar(title: Text("Appiadas")),

      body: Container(

        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: const BoxDecoration(

          image: DecorationImage(image: AssetImage("images/background_joker.png"), 
          fit: BoxFit.cover,
          ),
        ),


        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            Text(
              
              _jokerSelected,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrangeAccent
              ),
            ),

            SizedBox(height: 24,),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(onPressed: _tellJoker, child: Text("Nova piada!")),
            )
          ],
        ),
      ),
    );
  }
}