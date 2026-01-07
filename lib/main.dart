import 'package:animation/explicit.dart';
import 'package:animation/implicit.dart';
import 'package:animation/theme/dark_theme.dart';
import 'package:animation/theme/light_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: ThemeMode.system,
      theme: light,
      darkTheme: dark,
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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

  void navigate({required bool isImplicit}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            isImplicit ? ImplicitAnimationsDemo() : ExplicitAnimationDemo(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 20,
        children: [
          FloatingActionButton(
            heroTag: "Implicit",
            onPressed: () {
              navigate(isImplicit: true);
            },
            tooltip: 'Implicit',
            child: const Icon(Icons.near_me),
          ),
          FloatingActionButton(
            heroTag: "Explicit",
            onPressed: () {
              navigate(isImplicit: false);
            },
            tooltip: 'Explicit',
            child: const Icon(Icons.near_me),
          ),
        ],
      ),
    );
  }
}
