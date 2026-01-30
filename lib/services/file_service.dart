import 'dart:io';
import 'package:path_provider/path_provider.dart';

/// Service that manages local file operations for KML generation.
///
/// Provides:
/// - Temporary file creation for KML uploads
/// - Image file management
/// - Cache directory management
class FileService {
  /// Creates a temporary KML file with the given [fileName] and [content].
  /// Returns the created File.
  Future<File> createFile(String fileName, String content) async {
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$fileName');
    await file.writeAsString(content);
    return file;
  }

  /// Creates a temporary image file from the given [bytes].
  /// Returns the created File.
  Future<File> createImageFromBytes(String fileName, List<int> bytes) async {
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$fileName');
    await file.writeAsBytes(bytes);
    return file;
  }

  /// Creates a reference to an asset image for upload.
  /// The image should exist in the assets folder.
  /// Returns a File pointing to a copy in the temp directory.
  Future<File> createImage(String imageName, String assetPath) async {
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$imageName');
    // Note: In production, you'd read from assets and write to temp
    // This is a placeholder for the pattern
    return file;
  }

  /// Deletes a temporary file by [fileName].
  Future<void> deleteFile(String fileName) async {
    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/$fileName');
    if (await file.exists()) {
      await file.delete();
    }
  }

  /// Clears all temporary files created by this service.
  Future<void> clearTempFiles() async {
    final directory = await getTemporaryDirectory();
    final files = directory.listSync();
    for (var file in files) {
      if (file is File && file.path.endsWith('.kml')) {
        await file.delete();
      }
    }
  }

  /// Gets the path to the temporary directory.
  Future<String> getTempPath() async {
    final directory = await getTemporaryDirectory();
    return directory.path;
  }
}
