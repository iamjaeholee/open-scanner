import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:open_scanner/crop_controller.dart';

class CropScreen extends StatefulWidget {
  final img.Image sourceImage;
  final Uint8List imageBytes;
  final void Function(img.Image result)? onCropComplete;

  const CropScreen({
    super.key,
    required this.sourceImage,
    required this.imageBytes,
    this.onCropComplete,
  });

  @override
  State<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends State<CropScreen> {
  late final CropController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CropController(
      imageWidth: widget.sourceImage.width,
      imageHeight: widget.sourceImage.height,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildCornerHandle(int index, double scale) {
    const handleSize = 24.0;
    const radius = handleSize / 2;

    final corner = _controller.corners[index];
    final screenX = corner.$1 * scale;
    final screenY = corner.$2 * scale;

    return Positioned(
      left: screenX - radius,
      top: screenY - radius,
      child: GestureDetector(
        key: Key('corner_$index'),
        onPanUpdate: (details) {
          final newX = (corner.$1 + details.delta.dx / scale).clamp(
            0.0,
            widget.sourceImage.width.toDouble(),
          );
          final newY = (corner.$2 + details.delta.dy / scale).clamp(
            0.0,
            widget.sourceImage.height.toDouble(),
          );
          _controller.updateCorner(index: index, newPosition: (newX, newY));
        },
        child: Container(
          width: handleSize,
          height: handleSize,
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.7),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('영역 선택')),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio:
                    widget.sourceImage.width / widget.sourceImage.height,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final scale =
                        constraints.maxWidth / widget.sourceImage.width;
                    return ListenableBuilder(
                      listenable: _controller,
                      builder: (context, _) {
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Image.memory(widget.imageBytes),
                            for (var i = 0; i < 4; i++)
                              _buildCornerHandle(i, scale),
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => widget.onCropComplete?.call(
              _controller.cropDocument(widget.sourceImage),
            ),
            child: const Text('스캔 완료'),
          ),
        ],
      ),
    );
  }
}
