import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double top = 100;
  double left = 100;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Stack(
          children: [
            Positioned(
              top: top,
              left: left,
              child: GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    left += details.delta.dx;
                    top += details.delta.dy;
                  });
                },

                child: Image.network(
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQx3vPW4CuuWJ3AhjC7vVJ8ldlf7fLxGH0Sg&s",
                  width: 150,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
}
