// lib/widgets/custom_elevated_button.dart

import 'package:flutter/material.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/ui_helpers.dart';
import '../models/image_info.dart';
import 'common_card.dart';

class Button extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final BorderSide? side;
  final double? width;
  final bool fullWidth;
  const Button({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor = AppColors.secondary, // Default color
    this.textColor = AppColors.white, // Default color
    this.side,
    this.width,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? (fullWidth ? double.infinity : null),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          side: side,
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}

class DeleteButton extends StatelessWidget {
  const DeleteButton({
    super.key,
    this.onDeleteTap,
    this.radius = 5,
    this.height = 45,
    this.width = 35,
    this.cardColor,
    this.iconColor,
    this.border,
  });

  final void Function()? onDeleteTap;
  final double radius;
  final double height;
  final double width;
  final Color? cardColor;
  final Color? iconColor;
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onDeleteTap,
      child: CardView(
        color: cardColor,
        height: height,
        width: width,
        padding: AppPadding.all10,
        radius: radius,
        border: border ?? Border.all(width: 1.5, color: AppColors.borderColor),
        child: Image.asset(
          AppAssets.delete,
          color: iconColor ?? AppColors.red,
          height: 15,
          width: 15,
        ),
      ),
    );
  }
}

class IconImageButton extends StatelessWidget {
  const IconImageButton({
    super.key,
    this.onIconTap,
    this.radius = 5,
    this.height = 45,
    this.width = 35,
    this.cardColor,
    this.iconColor,
    this.border,
    this.type = ImageType.ASSET,
    this.icon,
    this.iconSize = 20,
  });

  final void Function()? onIconTap;
  final double radius;
  final double height;
  final double width;
  final Color? cardColor;
  final Color? iconColor;
  final BoxBorder? border;
  final ImageType type;
  final dynamic icon;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onIconTap,
      child: CardView(
        color: cardColor,
        height: height,
        width: width,
        // padding: padding10,
        radius: radius,
        border: border ?? Border.all(width: 1.5, color: AppColors.borderColor),
        child: Center(
          child: type == ImageType.ASSET
              ? Image.asset(
                  icon,
                  color: iconColor ?? AppColors.red,
                  height: 15,
                  width: 15,
                )
              : type == ImageType.ICON
                  ? Icon(
                      icon,
                      size: iconSize,
                      color: iconColor ?? AppColors.red,
                    )
                  : Image.network(
                      icon,
                      color: iconColor ?? AppColors.red,
                    ),
        ),
      ),
    );
  }
}
