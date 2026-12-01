import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

/// Saves and displays diary photos on every platform.
///
/// Phones and desktops keep a copy of the photo in the app documents folder.
/// Browsers have no file system, so there the photo is kept as a data URI.
class PhotoStore {
  static final Map<String, MemoryImage> _webImages = {};

  /// Copies [photo] into app storage and returns the string to keep in the entry.
  static Future<String> save(XFile photo) async {
    final bytes = await photo.readAsBytes();
    final isPng = bytes.length > 1 && bytes[0] == 0x89 && bytes[1] == 0x50;

    if (kIsWeb) {
      final mimeType = isPng ? 'image/png' : 'image/jpeg';
      return 'data:$mimeType;base64,${base64Encode(bytes)}';
    }

    final appDir = await getApplicationDocumentsDirectory();
    final photoDir = Directory('${appDir.path}/diary_photos');
    await photoDir.create(recursive: true);

    final dot = photo.name.lastIndexOf('.');
    final extension =
        dot >= 0 ? photo.name.substring(dot) : (isPng ? '.png' : '.jpg');
    final file = File(
        '${photoDir.path}/photo_${DateTime.now().microsecondsSinceEpoch}$extension');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  /// Returns the image for a saved photo, or null if it no longer exists.
  static ImageProvider? imageFor(String path) {
    if (path.startsWith('data:')) {
      // Cached so the same photo is not decoded again on every rebuild.
      return _webImages.putIfAbsent(
          path, () => MemoryImage(UriData.parse(path).contentAsBytes()));
    }
    if (kIsWeb) return null;
    final file = File(path);
    return file.existsSync() ? FileImage(file) : null;
  }
}
