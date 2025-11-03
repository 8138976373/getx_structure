// // =========================================================
// // lib/components/image_upload_view.dart - Cross-platform image upload
// // =========================================================

// import 'dart:io' show Platform; // Only import Platform from dart:io
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:provider/provider.dart';

// // FIX: Corrected import to the actual provider file name.
// import '../providers/image_provider.dart';
// // Primary brand color (assuming the app uses this color, as seen in the catalog screen)
// const Color _primaryColor = Color(0xFFC62828);

// class ImageUploadView extends StatelessWidget {
//   final int maxImages;

//   const ImageUploadView(
//       {super.key, this.hideTitle = false, this.maxImages = 5});
//   final bool hideTitle;

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ImageUploadProvider>(
//       builder: (context, provider, child) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             if (provider.selectedImages.isNotEmpty)
//               _buildImageGridView(context, provider),
            
//             // Toggle between Icon only (if hideTitle is true) or the full button row
//             hideTitle
//                 ? InkWell(
//                     onTap: provider.isUploading
//                         ? null
//                         : () => _showImageSourceDialog(context, provider),
//                     child: const Icon(Icons.add_photo_alternate,
//                         size: 24, color: _primaryColor),
//                   )
//                 : Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 12.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         if (provider.selectedImages.length < maxImages)
//                           InkWell(
//                             onTap: provider.isUploading
//                                 ? null
//                                 : () =>
//                                     _showImageSourceDialog(context, provider),
//                             child: Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 color: _primaryColor.withOpacity(0.05),
//                                 borderRadius: BorderRadius.circular(10),
//                                 border: Border.all(
//                                     color: _primaryColor.withOpacity(0.3)),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Icon(Icons.add_photo_alternate,
//                                       size: 24, color: _primaryColor),
//                                   const SizedBox(width: 8),
//                                   Text(
//                                     'Add Image (${provider.selectedImages.length}/$maxImages)',
//                                     style: const TextStyle(
//                                         color: _primaryColor,
//                                         fontWeight: FontWeight.bold),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),

//             if (provider.selectedImages.isNotEmpty)
//               _buildUploadButton(context, provider),
            
//             if (provider.isUploading)
//               Padding(
//                 padding: const EdgeInsets.only(top: 8.0),
//                 child: LinearProgressIndicator(
//                   value: provider.uploadProgress,
//                   backgroundColor: Colors.grey[200],
//                   color: _primaryColor,
//                   minHeight: 8.0,
//                 ),
//               ),
//           ],
//         );
//       },
//     );
//   }

//   Widget _buildImageGridView(
//       BuildContext context, ImageUploadProvider provider) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12.0),
//       child: GridView.builder(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 3,
//           crossAxisSpacing: 8,
//           mainAxisSpacing: 8,
//         ),
//         itemCount: provider.selectedImages.length,
//         itemBuilder: (context, index) {
//           final imageData = provider.selectedImages[index];

//           // Use Widget directly to handle cross-platform images and fallbacks
//           Widget imageWidget;
//           if (kIsWeb && imageData.bytes != null) {
//             imageWidget = Image.memory(
//               imageData.bytes!,
//               fit: BoxFit.cover, // Changed from contain to cover for better grid fill
//             );
//           } else if (!kIsWeb && imageData.file != null) {
//             imageWidget = Image.file(
//               imageData.file!,
//               fit: BoxFit.cover, // Changed from contain to cover for better grid fill
//             );
//           } else {
//             // Fallback for when image data is unexpectedly null
//             imageWidget = Container(
//               color: Colors.grey[300],
//               child: const Center(
//                 child: Icon(Icons.broken_image, color: Colors.red, size: 30),
//               ),
//             );
//           }

//           return Stack(
//             children: [
//               // --- Image Container ---
//               Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 clipBehavior: Clip.antiAlias, // Ensures image respects rounded corners
//                 child: imageWidget,
//               ),

//               // Close button
//               Positioned(
//                 top: 4,
//                 right: 4,
//                 child: GestureDetector(
//                   onTap: () => provider.removeImage(index),
//                   child: Container(
//                     padding: const EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: Colors.black.withOpacity(0.6),
//                       shape: BoxShape.circle,
//                     ),
//                     child:
//                         const Icon(Icons.close, size: 16, color: Colors.white),
//                   ),
//                 ),
//               ),

//               // Upload status indicator overlay
//               if (imageData.status == 'done')
//                 const Positioned.fill(
//                   child: Center(
//                     child: Icon(Icons.check_circle, color: Colors.green, size: 40),
//                   ),
//                 )
//               else if (imageData.status == 'uploading')
//                 Positioned.fill(
//                   child: Container(
//                     color: Colors.black.withOpacity(0.5),
//                     child: const Center(
//                       child: SizedBox(
//                         height: 24,
//                         width: 24,
//                         child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
//                       ),
//                     ),
//                   ),
//                 )
//             ],
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildUploadButton(
//       BuildContext context, ImageUploadProvider provider) {
//     // Only enable if images are selected AND not currently uploading/done
//     final canUpload = provider.selectedImages.isNotEmpty && 
//                      !provider.isUploading &&
//                      provider.selectedImages.any((img) => img.status == 'pending' || img.status == 'error');

//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//       child: ElevatedButton(
//         onPressed: canUpload
//             ? () async {
//                 try {
//                   await provider.uploadImages();
//                   // SnackBar notification for success
//                   if (context.mounted) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                             content: Text('Images uploaded successfully!')),
//                       );
//                   }
//                 } catch (e) {
//                   // SnackBar notification for error
//                   if (context.mounted) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(content: Text('Upload failed: $e')),
//                       );
//                   }
//                 }
//               }
//             : null,
//         style: ElevatedButton.styleFrom(
//           minimumSize: const Size(double.infinity, 50),
//           backgroundColor: _primaryColor,
//           foregroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           elevation: 4,
//         ),
//         child: provider.isUploading
//             ? const SizedBox(
//                 height: 20,
//                 width: 20,
//                 child: CircularProgressIndicator(
//                   color: Colors.white,
//                   strokeWidth: 3,
//                 ),
//               )
//             : Text(
//                 provider.selectedImages.any((img) => img.status == 'pending' || img.status == 'error')
//                     ? 'Upload Images'
//                     : 'All Uploaded', 
//                 style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
//               ),
//       ),
//     );
//   }

//   Future<void> _checkPermissionsAndShowDialog(
//       BuildContext context, ImageUploadProvider provider) async {
//     // Only check permissions on non-web platforms
//     if (!kIsWeb) {
//       if (Platform.isAndroid || Platform.isIOS) {
        
//         // --- 1. Request Photo/Storage Permission for Gallery ---
//         var photoStatus = await Permission.photos.request();
//         if (photoStatus.isDenied || photoStatus.isPermanentlyDenied) {
//           if (context.mounted) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text('Photo permission denied. Cannot select image.')),
//             );
//           }
//           return;
//         }

//         // --- 2. Request Camera Permission for Camera option ---
//         var cameraStatus = await Permission.camera.status;
//         if (cameraStatus.isDenied) {
//           cameraStatus = await Permission.camera.request();
//         }

//         // Note: We don't block the dialog if camera is denied, but we will check it 
//         // when the user explicitly taps the 'Camera' option in the dialog.
//         // The check below will show the dialog if photo permission is granted.
//       }
//     }
    
//     // Show the dialog only if permissions are granted or on a platform that doesn't need them
//     if (context.mounted) {
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text('Add Images'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               ListTile(
//                 leading: const Icon(Icons.photo_library, color: _primaryColor),
//                 title: const Text('Gallery'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   // Since photo permission was checked before showing the dialog, we proceed.
//                   provider.pickImages(context);
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.camera_alt, color: _primaryColor),
//                 title: const Text('Camera'),
//                 onTap: () async {
//                   Navigator.pop(context);
//                   // Re-check camera permission right before using it
//                   if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
//                      var cameraStatus = await Permission.camera.request();
//                      if (cameraStatus.isGranted) {
//                         provider.captureImage(context);
//                      } else if (context.mounted) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(content: Text('Camera permission denied. Cannot capture image.')),
//                         );
//                      }
//                   } else {
//                      // For web/desktop, just proceed, provider will handle any failures.
//                      provider.captureImage(context);
//                   }
//                 },
//               ),
//             ],
//           ),
//         ),
//       );
//     }
//   }

//   // Rename the original method to call the new one
//   Future<void> _showImageSourceDialog(BuildContext context, ImageUploadProvider provider) async {
//       await _checkPermissionsAndShowDialog(context, provider);
//   }
// }
