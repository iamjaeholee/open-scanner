import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.imageBytes, this.onShareTap});
  final Uint8List imageBytes;
  final VoidCallback? onShareTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('스캔 결과')),
      body: Column(
        children: [
          Expanded(child: Center(child: Image.memory(imageBytes))),
          ElevatedButton.icon(
            icon: const Icon(Icons.share),
            label: const Text('공유하기'),
            onPressed: onShareTap,
          ),
        ],
      ),
    );
  }
}
