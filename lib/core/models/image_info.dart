import 'dart:io';
import 'dart:typed_data';

/// A simple model to hold image data, supporting both file-based (mobile/desktop)
/// and byte array-based (web) platforms.
class ImageData {
  /// File reference for mobile/desktop.
  final File? file;

  /// Byte data for web.
  final Uint8List? bytes;

  /// The name of the file.
  final String name;

  /// Optional: Status of the upload (e.g., 'pending', 'uploading', 'done', 'error')
  final String status;

  /// Optional: The final URL of the image after it has been uploaded.
  final String? imageUrl;

  ImageData({
    this.file,
    this.bytes,
    required this.name,
    this.status = 'pending',
    this.imageUrl,
  }) : assert(file != null || bytes != null, 'Either file or bytes must be provided.');

  ImageData copyWith({
    String? status,
    String? imageUrl,
  }) {
    return ImageData(
      file: file,
      bytes: bytes,
      name: name,
      status: status ?? this.status,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}


// ignore: constant_identifier_names
enum ImageType { FILE, NETWORK, ASSET, MEMORY, ICON }

class PickedImages {
  String? imageUrl;
  Uint8List? bytes;
  ImageType type;
  bool isPrimary;

  PickedImages({
    this.imageUrl,
    this.bytes,
    this.type = ImageType.FILE,
    this.isPrimary = false,
  });
}
