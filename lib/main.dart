import 'package:flutter/material.dart';

void main() {
  runApp(const Appiadas());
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("Appiadas")),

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
          children: [],
        ),
      ),
    );
  }
}