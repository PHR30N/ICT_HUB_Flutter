import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Session 3 Flutter',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Session 3 Flutter Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
     
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
        title: const Text("Session 3 Flutter App"),
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
              width: double.infinity,
              color: Colors.blue,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Icon 1'),
                      IconButton(onPressed: (){}, icon: const Icon(Icons.add_circle_outlined)),
                    ],
                  ),
                ),
              ),
            Expanded(
              child: Container(
              width: double.infinity,
                color: Colors.green,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Icon 2'),
                      IconButton(onPressed: (){}, icon: const Icon(Icons.add_circle_outlined)),
                    ],
                  ),
                ),
            ),
            Expanded(
              child: Container(
              width: double.infinity,
              color: Colors.red,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Icon 3'),
                      IconButton(onPressed: (){}, icon: const Icon(Icons.add_circle_outlined)),
                    ],
                  ),
              ),
            ),
          ],
      )
    );
  }
}
