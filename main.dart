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
  bool isThemeChanged = false;
  bool text = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Theme Example',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black,
            ),
          ),
        ),
        backgroundColor: isThemeChanged ? Colors.black : Colors.grey,

        body: Column(
          children: [
            Text(
              text ? 'Light Theme' : 'Dark Theme',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 8.0),
              child: SwitchListTile(
                title: const Text(
                  'Change Theme',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                value: isThemeChanged,
                onChanged: (bool value) {
                  setState(() {
                    isThemeChanged = value;
                    text = !text;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
