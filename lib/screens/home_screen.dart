import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import '../services/photo_service.dart';
import '../services/zip_service.dart';
import 'dart:io';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PhotoService _photoService = PhotoService();
  final ZipService _zipService = ZipService();
  
  List<XFile> _selectedPhotos = [];
  bool _isLoading = false;
  String _statusMessage = '';

  @override
  void initState() {
    super.initState();
    // Permissions will be requested when needed by the image picker
  }

  Future<void> _selectPhotos() async {
    try {
      print('Starting photo selection...');
      final List<XFile> photos = await _photoService.pickMultipleImages();
      print('Successfully picked ${photos.length} photos');
      setState(() {
        _selectedPhotos = photos;
        _statusMessage = 'Selected ${photos.length} photos';
      });
    } catch (e) {
      print('Error in _selectPhotos: $e');
      _showError('Error selecting photos: $e');
    }
  }

  Future<void> _createZipAndShare() async {
    if (_selectedPhotos.isEmpty) {
      _showError('Please select photos first');
      return;
    }

    setState(() {
      _isLoading = true;
      _statusMessage = 'Creating zip file...';
    });

    try {
      // Create zip file
      final String zipPath = await _zipService.createZipFromPhotos(_selectedPhotos);
      
      setState(() {
        _statusMessage = 'Zip created successfully! Opening share dialog...';
      });

      // Share using native share intent
      await Share.shareXFiles(
        [XFile(zipPath)],
        text: 'Photos zip file created with Photo Zip Share app',
        subject: 'Photos Zip File',
      );
      
      setState(() {
        _statusMessage = 'Zip file ready to share!';
        _isLoading = false;
      });

      _showSuccess('Photos zipped successfully! Share dialog opened.');
      
    } catch (e) {
      setState(() {
        _isLoading = false;
        _statusMessage = 'Error: $e';
      });
      _showError('Error: $e');
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        action: message.contains('Settings') 
          ? SnackBarAction(
              label: 'Open Settings',
              textColor: Colors.white,
              onPressed: () => openAppSettings(),
            )
          : null,
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photo Zip Share'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Icon(
                      Icons.photo_library,
                      size: 64,
                      color: Colors.blue,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Selected Photos: ${_selectedPhotos.length}',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _statusMessage,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (_selectedPhotos.isNotEmpty)
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: _selectedPhotos.length,
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(_selectedPhotos[index].path),
                        fit: BoxFit.cover,
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _selectPhotos,
              icon: const Icon(Icons.add_photo_alternate),
              label: const Text('Select Photos'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _isLoading || _selectedPhotos.isEmpty 
                  ? null 
                  : _createZipAndShare,
              icon: _isLoading 
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.archive),
              label: Text(_isLoading ? 'Processing...' : 'Create Zip & Share'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
