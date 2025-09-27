import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';

/// Pick single image from gallery and return as bytes
Future<Uint8List?> pickImageFromGallery() async {
  try {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 2000,
      maxHeight: 2000,
    );

    if (image != null) {
      return await image.readAsBytes(); // <-- Web + Mobile safe
    }
  } catch (e) {
    print("Error picking image: $e");
  }
  return null;
}
