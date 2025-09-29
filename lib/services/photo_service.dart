import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';

class PhotoService {
  final ImagePicker _picker = ImagePicker();

  Future<List<XFile>> pickMultipleImages() async {
    try {
      // For iOS, we can try to pick images directly without explicit permission check
      // as the image picker will handle the permission request internally
      print('Attempting to pick multiple images...');
      
      final List<XFile> images = await _picker.pickMultiImage();
      print('Picked ${images.length} images');
      
      if (images.isEmpty) {
        throw Exception('No images selected');
      }

      return images;
    } catch (e) {
      print('Error in pickMultipleImages: $e');
      
      // If permission is permanently denied, provide helpful message
      if (e.toString().contains('permanentlyDenied') || e.toString().contains('denied')) {
        throw Exception('Photos permission is required. Please enable it in Settings > Privacy & Security > Photos > Photo Zip Share');
      }
      
      rethrow;
    }
  }

  Future<XFile?> pickSingleImage() async {
    try {
      // For iOS, we can try to pick images directly without explicit permission check
      // as the image picker will handle the permission request internally
      print('Attempting to pick single image...');
      
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      print('Picked single image: ${image?.path}');
      return image;
    } catch (e) {
      print('Error in pickSingleImage: $e');
      
      // If permission is permanently denied, provide helpful message
      if (e.toString().contains('permanentlyDenied') || e.toString().contains('denied')) {
        throw Exception('Photos permission is required. Please enable it in Settings > Privacy & Security > Photos > Photo Zip Share');
      }
      
      rethrow;
    }
  }
}

