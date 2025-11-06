import 'package:flutter/material.dart';

class Task9Screen extends StatefulWidget {
  const Task9Screen({Key? key}) : super(key: key);

  @override
  _Task9ScreenState createState() => _Task9ScreenState();
}

class _Task9ScreenState extends State<Task9Screen> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey();
  final List<String> _items = [];

  int _counter = 1;

  void _addItem() {
    final index = _items.length;
    _items.add('Item $_counter');
    _counter++;
    _listKey.currentState?.insertItem(index);
  }

  Widget _buildItem(BuildContext context, int index, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        margin: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        child: ListTile(
          title: Text(_items[index]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('AnimatedList')),
      body: Column(
        children: [
          Expanded(
            child: AnimatedList(
              key: _listKey,
              initialItemCount: _items.length,
              itemBuilder: _buildItem,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: _addItem,
              child: Text('Add Item'),
            ),
          ),
        ],
      ),
    );
  }
}
