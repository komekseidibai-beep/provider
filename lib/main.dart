import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ColorProvider(),
      child: const MyApp(),
    ),
  );
}

class ColorProvider extends ChangeNotifier {
  bool _isOn = false;

  bool get isOn => _isOn;

  Color get squareColor =>
      _isOn ? const Color(0xFF52D819) : const Color(0xFFBEE08E);

  Color get titleColor =>
      _isOn ? const Color(0xFFF062B0) : const Color(0xFFC9907A);

  void toggle(bool value) {
    _isOn = value;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ColorProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          'Homework Provider',
          style: TextStyle(color: provider.titleColor),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              width: 200,
              height: 200,
              color: provider.squareColor,
            ),
            const SizedBox(height: 10),
            Switch(
              value: provider.isOn,
              activeThumbColor: Colors.blue,
              onChanged: context.read<ColorProvider>().toggle,
            ),
          ],
        ),
      ),
    );
  }
}