import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 70,
                backgroundImage: const AssetImage('assets/images/profile.jpg'),
              ),
              const SizedBox(height: 20),
              Text(
                'Krishna Poudel',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text('Student ID: 2024591287'),
              const SizedBox(height: 16),
              const Text(
                'Krishna Kitchen',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text('Mobile App Design, Final Project 2026-2'),
            ],
          ),
        ),
      ),
    );
  }
}