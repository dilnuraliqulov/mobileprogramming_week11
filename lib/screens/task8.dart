import 'package:flutter/material.dart';

class Task8Screen extends StatefulWidget {
  const Task8Screen({Key? key}) : super(key: key);

  @override
  _Task8ScreenState createState() => _Task8ScreenState();
}

class _Task8ScreenState extends State<Task8Screen> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: _isDarkMode ? Brightness.dark : Brightness.light,
        primarySwatch: Colors.blue,
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('Themed App')),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Dark Mode'),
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
        ),
      ),
    );
  }
}
