import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Magic Ball"),
          foregroundColor: Colors.blue[500],
        ),
        backgroundColor: Colors.blue,
        body: BallPage(),
      ),
    ),
  );
}

class BallPage extends StatefulWidget {
  const BallPage({super.key});

  @override
  State<BallPage> createState() => _BallPageState();
}

class _BallPageState extends State<BallPage> {
  int ballNumber = 1;

  void handleBallClick() {
    int randomNumber = Random().nextInt(5) + 1;
    setState(() {
      ballNumber = randomNumber;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 30.0, left: 20.0, right: 20.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Ask me anything...',
                  fillColor: Colors.white,
                  prefixIcon: Icon(
                    Icons.question_answer_outlined,
                    color: Colors.white,
                  ),
                  labelStyle: TextStyle(color: Colors.white),
                  hintStyle: TextStyle(color: Colors.lightBlue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(color: Colors.white, width: 1.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: handleBallClick,
              child: Image.asset('assets/images/ball$ballNumber.png'),
            ),
          ),
        ],
      ),
    );
  }
}
