import 'package:flutter/material.dart';
import '../widgets/custom_title_task2.dart';
import '../widgets/custom_counter_task3.dart';
import 'dart:math';

class Task10Screen extends StatefulWidget {
  const Task10Screen({Key? key}) : super(key: key);

  @override
  _Task10ScreenState createState() => _Task10ScreenState();
}

class _Task10ScreenState extends State<Task10Screen> {
  bool _isDarkMode = false;

  Color _containerColor = Colors.blue;
  double _containerWidth = 100;
  double _containerHeight = 100;
  double _borderRadius = 10;

  void _changeContainer() {
    setState(() {
      _containerColor = Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1);
      _containerWidth = 50 + Random().nextInt(150).toDouble();
      _containerHeight = 50 + Random().nextInt(150).toDouble();
      _borderRadius = Random().nextDouble() * 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: _isDarkMode ? Brightness.dark : Brightness.light,
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Mini Project UI'),
          actions: [
            Switch(
              value: _isDarkMode,
              onChanged: (val) {
                setState(() {
                  _isDarkMode = val;
                });
              },
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTitle(text: 'Welcome!', color: Colors.orange),
              SizedBox(height: 20),
              CustomCounter(),
              SizedBox(height: 20),
              GestureDetector(
                onTap: _changeContainer,
                child: AnimatedContainer(
                  width: _containerWidth,
                  height: _containerHeight,
                  decoration: BoxDecoration(
                    color: _containerColor,
                    borderRadius: BorderRadius.circular(_borderRadius),
                  ),
                  duration: Duration(seconds: 1),
                  curve: Curves.easeInOut,
                ),
              ),
              SizedBox(height: 20),
              Text('Tap the box to animate', style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
