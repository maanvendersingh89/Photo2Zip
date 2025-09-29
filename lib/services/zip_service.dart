import 'dart:io';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';

class ZipService {
  Future<String> createZipFromPhotos(List<XFile> photos) async {
    if (photos.isEmpty) {
      throw Exception('No photos to zip');
    }

    // Create archive
    final Archive archive = Archive();

    // Add each photo to the archive
    for (int i = 0; i < photos.length; i++) {
      final XFile photo = photos[i];
      final File file = File(photo.path);
      
      if (await file.exists()) {
        final Uint8List bytes = await file.readAsBytes();
        final String fileName = 'photo_${i + 1}.${_getFileExtension(photo.name)}';
        
        archive.addFile(ArchiveFile(fileName, bytes.length, bytes));
      }
    }

    // Encode the archive
    final List<int>? zipDataList = ZipEncoder().encode(archive);
    if (zipDataList == null) {
      throw Exception('Failed to create zip file');
    }
    final Uint8List zipData = Uint8List.fromList(zipDataList);
    
    // Get the documents directory
    final Directory appDir = await getApplicationDocumentsDirectory();
    final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    final String zipFileName = 'photos_$timestamp.zip';
    final String zipPath = '${appDir.path}/$zipFileName';
    
    // Write the zip file
    final File zipFile = File(zipPath);
    await zipFile.writeAsBytes(zipData);
    
    return zipPath;
  }

  String _getFileExtension(String fileName) {
    final int lastDotIndex = fileName.lastIndexOf('.');
    if (lastDotIndex != -1 && lastDotIndex < fileName.length - 1) {
      return fileName.substring(lastDotIndex + 1).toLowerCase();
    }
    return 'jpg'; // Default extension
  }

  Future<bool> deleteZipFile(String zipPath) async {
    try {
      final File zipFile = File(zipPath);
      if (await zipFile.exists()) {
        await zipFile.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
