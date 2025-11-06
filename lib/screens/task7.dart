import 'package:flutter/material.dart';

class Task7Screen extends StatefulWidget {
  const Task7Screen({Key? key}) : super(key: key);

  @override
  _Task7ScreenState createState() => _Task7ScreenState();
}

class _Task7ScreenState extends State<Task7Screen> {
  Color _bgColor = Colors.white;

  void _changeColor(Color color) {
    setState(() {
      _bgColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GestureDetector Practice')),
      body: GestureDetector(
        onTap: () => _changeColor(Colors.green),
        onDoubleTap: () => _changeColor(Colors.blue),
        onLongPress: () => _changeColor(Colors.red),
        child: Container(
          color: _bgColor,
          child: Center(
            child: Text(
              'Tap, Double Tap, or Long Press',
              style: TextStyle(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }
}
