import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Creative Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF160E42),
      ),
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  // Scale value for each button individually
  final Map<String, double> _buttonScales = {
    '+': 1.0,
    '-': 1.0,
    'RESET': 1.0,
  };

  void _animateButton(String key, VoidCallback action) {
    setState(() {
      _buttonScales[key] = 0.9;
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _buttonScales[key] = 1.0;
        action();
      });
    });
  }

  void _increment() => _animateButton('+', () => _counter++);
  void _decrement() => _animateButton('-', () {
    if (_counter > 0) _counter--;
  });
  void _reset() => _animateButton('RESET', () => _counter = 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Title
              Text(
                'COUNTING APP',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  color: Colors.white.withOpacity(0.9),
                  shadows: const [
                    Shadow(
                      offset: Offset(2, 2),
                      blurRadius: 4,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 50),
              // Counter display container
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black38,
                      offset: Offset(3, 3),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Text(
                  '$_counter',
                  style: const TextStyle(
                    fontSize: 110,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        offset: Offset(3, 3),
                        blurRadius: 6,
                        color: Colors.black45,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
              // Buttons arranged: + and - side by side, RESET centered below
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _dynamicButton('+', const Color(0xFFC70E66), _increment),
                      const SizedBox(width: 25),
                      _dynamicButton('-', const Color(0xFFAED7EB), _decrement),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Center(
                    child:
                    _dynamicButton('RESET', const Color(0xFF3DB39D), _reset),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dynamicButton(String label, Color color, VoidCallback onTap) {
    return AnimatedScale(
      scale: _buttonScales[label] ?? 1.0,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeInOut,
      child: ElevatedButton(
        onPressed: () => _animateButton(label, onTap),
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withOpacity(0.85),
          foregroundColor: Colors.black87,
          padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 10,
          shadowColor: Colors.black87,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}
