import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_constants.dart';

class ImageContainer extends StatelessWidget {
  const ImageContainer({
    super.key,
    this.height = 70,
    this.width = 75,
    this.margin,
    this.color,
    this.bgColor,
    this.fit = BoxFit.contain,
    this.url = AppConstants.imageUrlDummy,
    this.radius = 25,
    this.boxShadow,
    // this.child,
    this.padding,
    this.imagePadding,
    this.border,
  });
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? imagePadding;
  final double height;
  final double radius;
  final double width;
  final String url;
  final BoxFit? fit;
  final List<BoxShadow>? boxShadow;
  // final Widget? child;
  final Color? color;
  final Color? bgColor;
  final BoxBorder? border;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Container(
        margin: margin,
        height: height,
        padding: imagePadding,
        width: width,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
            border: border,
            // image: const DecorationImage(image: NetworkImage(AppConstants.imageUrlDummy)),
            // color: color ? cardBlueColor,
            borderRadius: BorderRadius.circular(radius),
            color: bgColor ?? AppColors.white,
            boxShadow: boxShadow ?? []),
        child: kIsWeb
            ?
            // Image.network(
            //     url,
            //     fit: fit ?? BoxFit.contain,
            //   )
            Image.network(
                url, // Use url if not null or empty, otherwise fallback to AppConstants.imageUrlDummy
                fit: fit ?? BoxFit.contain,
                loadingBuilder: (BuildContext context, Widget child,
                    ImageChunkEvent? loadingProgress) {
                  if (loadingProgress == null) {
                    return child;
                  }
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
                errorBuilder: (BuildContext context, Object error,
                    StackTrace? stackTrace) {
                  return Image.network(
                    AppConstants
                        .imageUrlDummy, // Fallback to AppConstants.imageUrlDummy in case of error
                    fit: fit ?? BoxFit.contain,
                  );
                },
              )
            : CachedNetworkImage(
                height: height,
                width: width,
                fit: url == AppConstants.imageUrlDummy ? BoxFit.contain : fit,
                imageUrl: url,
                progressIndicatorBuilder: (context, url, downloadProgress) {
                  return Image.network(
                    AppConstants.imageUrlDummy,
                    fit: BoxFit.contain,
                  );
                },
                errorWidget: (context, url, error) => Image.network(
                  AppConstants.imageUrlDummy,
                  fit: BoxFit.contain,
                ),
              ),
      ),
    );
  }
}

class ImageContainerWeb extends StatelessWidget {
  const ImageContainerWeb({
    super.key,
    this.height = 70,
    this.width = 75,
    this.margin,
    this.color,
    this.bgColor,
    this.fit = BoxFit.contain,
    this.url = AppConstants.imageUrlDummy,
    this.radius = 25,
    this.boxShadow,
    // this.child,
    this.padding,
    this.imagePadding,
    this.border,
  });
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? imagePadding;
  final double height;
  final double radius;
  final double width;
  final String url;
  final BoxFit? fit;
  final List<BoxShadow>? boxShadow;
  // final Widget? child;
  final Color? color;
  final Color? bgColor;
  final BoxBorder? border;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: kIsWeb
          ? ClipRRect(
              borderRadius: BorderRadius.circular(width),
              child: Align(
                alignment: Alignment.center,
                child: SizedBox(
                  height: height,
                  width: width,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: Image.network(
                      url,
                      fit: fit ?? BoxFit.cover,
                    ),
                  ),
                ),
              ),
            )
          : CachedNetworkImage(
              height: height,
              width: width,
              fit: url == AppConstants.imageUrlDummy ? BoxFit.contain : fit,
              imageUrl: url,
              progressIndicatorBuilder: (context, url, downloadProgress) {
                return Image.network(
                  AppConstants.imageUrlDummy,
                  fit: BoxFit.contain,
                );
              },
              errorWidget: (context, url, error) => Image.network(
                AppConstants.imageUrlDummy,
                fit: BoxFit.contain,
              ),
            ),
    );
  }
}

class ImageContainerLocal extends StatelessWidget {
  const ImageContainerLocal({
    super.key,
    this.height = 70,
    this.width = 75,
    this.margin,
    this.color,
    this.bgColor,
    this.fit = BoxFit.cover,
    this.url = AppConstants.imageUrlDummy,
    this.radius = 25,
    this.boxShadow,
    // this.child,
    this.padding,
  });
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double height;
  final double radius;
  final double width;
  final String url;
  final BoxFit? fit;
  final List<BoxShadow>? boxShadow;
  // final Widget? child;
  final Color? color;
  final Color? bgColor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Container(
          margin: margin,
          height: height,
          width: width,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
              // image: const DecorationImage(image: NetworkImage(AppConstants.imageUrlDummy)),
              // color: color ? cardBlueColor,
              borderRadius: BorderRadius.circular(radius),
              color: bgColor ?? AppColors.white,
              boxShadow: boxShadow ?? []),
          child: Image.asset(
            url,
            fit: BoxFit.contain,
          )),
    );
  }
}

// lib/components/image_component.dart

class ImageComponent extends StatelessWidget {
  final String imageUrl;
  final String? tag;
  final double height;
  final double borderRadius;

  const ImageComponent({
    super.key,
    required this.imageUrl,
    this.tag,
    this.height = 250,
    this.borderRadius = 20,
  });

  @override
  Widget build(BuildContext context) {
    final isNetwork = imageUrl.startsWith('http');

    return ClipRRect(
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.vertical(top: Radius.circular(borderRadius)),
      child: Stack(
        children: [
          // --- Image ---
          isNetwork
              ? Image.network(
                  imageUrl,
                  height: height,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: height,
                    color: Colors.grey.shade200,
                    child:
                        const Center(child: Icon(Icons.broken_image, size: 48)),
                  ),
                )
              : Image.asset(
                  imageUrl,
                  height: height,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),

          // --- Tag label ---
          if (tag != null)
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  tag!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
