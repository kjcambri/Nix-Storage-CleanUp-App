import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:flutter/foundation.dart';

/// Image utility functions
/// Implements Core Rule #2: Privacy First - Only use 256px thumbnails
class ImageUtils {
  /// Maximum thumbnail size (256px as per core rule)
  static const int maxThumbnailSize = 256;

  /// Create a 256px thumbnail from an image file
  /// Returns null if processing fails
  static Future<Uint8List?> createThumbnail(File imageFile) async {
    try {
      final imageBytes = await imageFile.readAsBytes();
      return createThumbnailFromBytes(imageBytes);
    } catch (e) {
      debugPrint('Error creating thumbnail from file: $e');
      return null;
    }
  }

  /// Create a 256px thumbnail from image bytes
  /// Returns null if processing fails
  static Uint8List? createThumbnailFromBytes(Uint8List imageBytes) {
    try {
      // Decode the image
      final originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) {
        debugPrint('Failed to decode image');
        return null;
      }

      // Calculate thumbnail dimensions while maintaining aspect ratio
      final thumbnail = img.copyResize(
        originalImage,
        width: maxThumbnailSize,
        height: maxThumbnailSize,
        interpolation: img.Interpolation.linear,
      );

      // Encode as JPEG (smaller file size)
      final thumbnailBytes = img.encodeJpg(thumbnail, quality: 85);
      
      return Uint8List.fromList(thumbnailBytes);
    } catch (e) {
      debugPrint('Error creating thumbnail from bytes: $e');
      return null;
    }
  }

  /// Validate that an image is a thumbnail (max 256px)
  /// Returns true if image is within size limits
  static Future<bool> isThumbnail(File imageFile) async {
    try {
      final imageBytes = await imageFile.readAsBytes();
      final image = img.decodeImage(imageBytes);
      
      if (image == null) return false;
      
      return image.width <= maxThumbnailSize && 
             image.height <= maxThumbnailSize;
    } catch (e) {
      debugPrint('Error validating thumbnail: $e');
      return false;
    }
  }

  /// Get image dimensions
  static Future<Map<String, int>?> getImageDimensions(File imageFile) async {
    try {
      final imageBytes = await imageFile.readAsBytes();
      final image = img.decodeImage(imageBytes);
      
      if (image == null) return null;
      
      return {
        'width': image.width,
        'height': image.height,
      };
    } catch (e) {
      debugPrint('Error getting image dimensions: $e');
      return null;
    }
  }

  /// Validate image file before upload
  /// Ensures image is a thumbnail and within size limits
  static Future<bool> validateImageForUpload(File imageFile) async {
    try {
      // Check file size (max 500KB for thumbnails)
      final fileSize = await imageFile.length();
      if (fileSize > 500 * 1024) {
        debugPrint('Image file too large: $fileSize bytes');
        return false;
      }

      // Check dimensions
      final isThumb = await isThumbnail(imageFile);
      if (!isThumb) {
        debugPrint('Image exceeds thumbnail size limits');
        return false;
      }

      return true;
    } catch (e) {
      debugPrint('Error validating image: $e');
      return false;
    }
  }
}

