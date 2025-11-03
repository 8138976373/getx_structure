// // =========================================================
// // lib/components/image_slider.dart - Cross-platform Provider version
// // =========================================================
// import 'dart:io';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../models/image_info.dart';
// import '../providers/image_slider_provider.dart';
// import 'common_card.dart';
// import 'common_button.dart';
// import 'initial_loading_screen.dart';

// class ImageSlider extends StatelessWidget {
//   final double? height;
//   final double? width;
//   final double radius;
//   final Widget? bottomTile;

//   const ImageSlider({
//     super.key,
//     this.height,
//     this.width,
//     this.radius = 8,
//     this.bottomTile,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Consumer<ImageSliderProvider>(
//       builder: (context, provider, child) {
//         if (provider.loading) {
//           return const InitialLoadingScreen();
//         }

//         return CardView(
//           height: height ?? MediaQuery.of(context).size.height * 0.8,
//           width: width ?? MediaQuery.of(context).size.width * 0.8,
//           radius: radius,
//           child: Column(
//             children: [
//               SizedBox(
//                 height: (height ?? MediaQuery.of(context).size.height * 0.8) - 100,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: provider.images.length,
//                   itemBuilder: (context, index) {
//                     final image = provider.images[index];
//                     return ExpandedCardView(
//                       padding: const EdgeInsets.all(8),
//                       margin: const EdgeInsets.all(5),
//                       radius: 6,
//                       border: Border.all(color: Colors.grey.shade300),
//                       child: Column(
//                         children: [
//                           Expanded(
//                             child: Stack(
//                               children: [
//                                 _buildImageDisplay(image),
//                                 Positioned(
//                                   top: 10,
//                                   right: 10,
//                                   child: Column(
//                                     children: [
//                                       provider.imgDeleteLoading
//                                           ? CardView(
//                                               width: 35,
//                                               height: 38,
//                                               radius: 10,
//                                               color: Colors.red.withOpacity(.7),
//                                               child:
//                                                   const CupertinoActivityIndicator(
//                                                 radius: 8,
//                                                 color: Colors.white,
//                                               ),
//                                             )
//                                           : DeleteButton(
//                                               height: 38,
//                                               radius: 10,
//                                               border: Border.all(
//                                                   color: Colors.red.withOpacity(.7)),
//                                               iconColor: Colors.white,
//                                               cardColor: Colors.red.withOpacity(.7),
//                                               onDeleteTap: () {
//                                                 provider.deleteImage(index);
//                                               },
//                                             ),
//                                       const SizedBox(height: 5),
//                                       IconImageButton(
//                                         height: 38,
//                                         radius: 10,
//                                         border: Border.all(color: Colors.transparent),
//                                         iconColor: image.isPrimary
//                                             ? Colors.white
//                                             : Colors.green,
//                                         type: ImageType.ICON,
//                                         icon: Icons.star,
//                                         cardColor: image.isPrimary
//                                             ? Colors.green
//                                             : Colors.grey.shade300,
//                                         onIconTap: () {
//                                           provider.setPrimaryImage(index);
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           if (bottomTile != null) bottomTile!,
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   /// Display Image Cross-Platform
//   Widget _buildImageDisplay(PickedImages image) {
//     if (kIsWeb && image.bytes != null) {
//       return Image.memory(
//         image.bytes!,
//         width: 200,
//         height: 250,
//         fit: BoxFit.cover,
//       );
//     }

//     switch (image.type) {
//       case ImageType.FILE:
//         return Image.file(
//           File(image.imageUrl ?? ''),
//           width: 200,
//           height: 250,
//           fit: BoxFit.cover,
//         );
//       case ImageType.NETWORK:
//         return Image.network(
//           image.imageUrl ?? '',
//           width: 200,
//           height: 250,
//           fit: BoxFit.cover,
//           errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
//         );
//       case ImageType.ASSET:
//         return Image.asset(
//           image.imageUrl ?? '',
//           width: 200,
//           height: 250,
//           fit: BoxFit.cover,
//         );
//       default:
//         return const Icon(Icons.broken_image);
//     }
//   }
// }
