import 'package:flutter/material.dart';

class ImageViewer extends StatelessWidget {
  final String imageUrl;
  final bool isPrivate;

  const ImageViewer({
    required this.imageUrl,
    required this.isPrivate,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Image")),
      body: Center(
        child: Stack(
          children: [
            // Display the image
            Image.network(
              imageUrl,
              fit: BoxFit.contain,
              width: double.infinity,
              height: double.infinity,
            ),

            // Overlay label if image is private
            if (isPrivate)
              Positioned(
                bottom: 10,
                right: 10,
                child: Container(
                  color: Colors.black54,
                  padding: const EdgeInsets.all(8),
                  child: const Text(
                    "Private Image",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
