import 'package:flutter/material.dart';

class Task6Screen extends StatefulWidget {
  const Task6Screen({Key? key}) : super(key: key);

  @override
  _Task6ScreenState createState() => _Task6ScreenState();
}

class _Task6ScreenState extends State<Task6Screen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: Offset(-1, 0),
      end: Offset(1, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Explicit Animation')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SlideTransition(
            position: _animation,
            child: FlutterLogo(size: 100),
          ),
          SizedBox(height: 50),
          ElevatedButton(
            onPressed: _startAnimation,
            child: Text('Start Animation'),
          ),
        ],
      ),
    );
  }
}
