import 'package:flutter/material.dart';
import 'dart:math' as math;

class ScreenForWidgetTesting extends StatefulWidget {
  ScreenForWidgetTesting();

  @override
  State<StatefulWidget> createState() => ScreenForWidgetTestingState();
}

class ScreenForWidgetTestingState extends State<ScreenForWidgetTesting> {
  String text = '';
  @override
  Widget build(BuildContext context) {
    print(text);
    return Scaffold(
      body: Column(
        children: [
          SizedBox(child: Align(child: Text(text))),
          Center(key: Key('center1'), child: Text('Publish Widget')),
          IconButton(
            onPressed: () {
              setState(() {
                text = math.Random().nextInt(5).toString();
              });
            },
            icon: Icon(Icons.add, color: Colors.green),
          ),
          Center(
            key: Key('center2'),
            child: CircularProgressIndicator(color: Colors.green),
          ),
        ],
      ),
    );
  }
}
