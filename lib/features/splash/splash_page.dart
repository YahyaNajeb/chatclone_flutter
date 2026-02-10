import 'dart:async';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final _controller = PageController();
  int _index = 0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(seconds: 2), (t) {
      if (!mounted) return;
      _index = (_index + 1) % 2;
      _controller.animateToPage(_index, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
    });

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        children: [
          _buildSplash("ChatClone", "Fast. Simple. Secure."),
          _buildSplash("ChatClone", "WhatsApp-like UI demo."),
        ],
      ),
    );
  }

  Widget _buildSplash(String title, String subtitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(radius: 48, child: Icon(Icons.chat, size: 40)),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(10),
            child: const Icon(Icons.lock_outline),
          ),
        ],
      ),
    );
  }
}
