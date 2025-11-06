import 'package:flutter/material.dart';
import '../widgets/custom_title_task2.dart';
import '../widgets/custom_counter_task3.dart';

class Task2_3_4Screen extends StatelessWidget {
  const Task2_3_4Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Widgets Homepage')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomTitle(text: 'Welcome to Flutter!', color: Colors.blue),
            SizedBox(height: 30),
            CustomCounter(),
            SizedBox(height: 30),
            CustomTitle(text: 'Enjoy Coding!', color: Colors.green),
          ],
        ),
      ),
    );
  }
}
