import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const HiApp());
}

class HiApp extends StatelessWidget {
  const HiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Expanded(
                  child: Center(
                    child: Text(
                      'Hi',
                      style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      SystemNavigator.pop();
                      Future.delayed(const Duration(milliseconds: 300), () {
                        exit(0);
                      });
                    },
                    child: const Text('Exit', style: styleText),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

const styleText = TextStyle(fontSize: 18);
