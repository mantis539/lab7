import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  double _width = 150;
  double _height = 150;
  double _topRight = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurator')), 
      body: Padding(
        padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [

              Row(
                children: [
                  Text ("Width: ${_width.toStringAsFixed(2)}"),
                ],
              ),
              Slider(
                  value: _width,
                  min: 25,
                  max: 150,
                  onChanged: (value) {
                    setState(() {
                      _width = value;
                    });
                  }
              ),

              Row(
                children: [
                  Text ("Height: ${_height.toStringAsFixed(2)}"),
                ],
              ),
              Slider(
                  value: _height,
                  min: 25,
                  max: 150,
                  onChanged: (value) {
                    setState(() {
                      _height = value;
                    });
                  }
              ),

              Row(
                children: [
                  Text ("Top Right Radius: ${_topRight.toStringAsFixed(2)}"),
                ],
              ),
              Slider(
                  value: _topRight,
                  min: 0,
                  max: 100,
                  onChanged: (value) {
                    setState(() {
                      _topRight = value;
                    });
                  }
              ),

              Container(
                width: _width,
                height: _height,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(_topRight)
                  )
                ),
              ),
              const SizedBox(height: 30)
            ],
          )
      )
    );
  }

}