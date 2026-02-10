import 'package:flutter/material.dart';

class ChatPage extends StatelessWidget {
  final String contact;

  const ChatPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(contact)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          Align(
            alignment: Alignment.centerLeft,
            child: Card(child: Padding(
              padding: EdgeInsets.all(10),
              child: Text('Hello'),
            )),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Card(child: Padding(
              padding: EdgeInsets.all(10),
              child: Text('Hi 👋'),
            )),
          ),
        ],
      ),
    );
  }
}
