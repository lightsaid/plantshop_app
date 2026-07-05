import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _State();
}

class _State extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('大杂烩'),
      ),
      body: _body(),
    );
  }

  Widget _itemButton(String name, Function onTap) {
    return ElevatedButton(
      onPressed: () {
        Navigator.pushNamed(context, "/login");
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue[400],
      ),
      child: Text(
        name,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  _body() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          child: Wrap(
            runSpacing: 12,
            spacing: 12,
            children: [
              _itemButton('登陆页', () {}),
            ],
          ),
        ),
      ],
    );
  }
}
