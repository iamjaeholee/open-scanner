import 'package:flutter/material.dart';

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:open_scanner/result_screen.dart';

void main() {
  testWidgets(
    "ResultScreen displays scanned image and triggers onShareTap when trigger button is tapped",
    (tester) async {
      final imageBytes = Uint8List.fromList(
        img.encodePng(img.Image(width: 50, height: 50)),
      );

      var shareTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: ResultScreen(
            imageBytes: imageBytes,
            onShareTap: () => shareTapped = true,
          ),
        ),
      );

      expect(find.byType(Image), findsOneWidget);
      expect(find.text('공유하기'), findsOneWidget);

      await tester.tap(find.text('공유하기'));
      await tester.pump();

      expect(shareTapped, isTrue);
    },
  );
}
