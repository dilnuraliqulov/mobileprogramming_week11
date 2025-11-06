import 'package:flutter/material.dart';
import 'dart:math';

class Task5Screen extends StatefulWidget {
  const Task5Screen({Key? key}) : super(key: key);

  @override
  _Task5ScreenState createState() => _Task5ScreenState();
}

class _Task5ScreenState extends State<Task5Screen> {
  Color _color = Colors.blue;
  double _width = 100;
  double _height = 100;
  double _borderRadius = 8;

  void _changeProperties() {
    setState(() {
      _color = Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1);
      _width = 50 + Random().nextInt(150).toDouble();
      _height = 50 + Random().nextInt(150).toDouble();
      _borderRadius = Random().nextDouble() * 50;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedContainer')),
      body: Center(
        child: GestureDetector(
          onTap: _changeProperties,
          child: AnimatedContainer(
            width: _width,
            height: _height,
            decoration: BoxDecoration(
              color: _color,
              borderRadius: BorderRadius.circular(_borderRadius),
            ),
            duration: Duration(seconds: 1),
            curve: Curves.easeInOut,
          ),
        ),
      ),
    );
  }
}
