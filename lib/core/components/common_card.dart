import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/ui_helpers.dart';
import '../utils/device_info.dart';

class CardView extends StatelessWidget {
  const CardView({
    super.key,
    this.height,
    this.width = 250,
    this.clipBehavior = Clip.none,
    this.border,
    this.borderRadius,
    this.margin,
    this.color,
    this.radius = 20,
    this.boxShadow,
    this.child,
    this.padding,
    this.constraints,
  });
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final double radius;
  final double width;
  final List<BoxShadow>? boxShadow;
  final Widget? child;
  final Color? color;
  final Clip clipBehavior;
  final BorderRadiusGeometry? borderRadius;
  final BoxBorder? border;
  final BoxConstraints? constraints;
  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
          border: border ??
              Border.all(
                color: AppColors.secondary,
                // color: _borderColorAnimation.value!,
                width: 2,
              ),
          color: color ?? AppColors.lightBackground,
          //Theme.of(context).cardColor,
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
          boxShadow: boxShadow ??
              [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]),
      child: child,
    );
  }
}

class ExpandedCardView extends StatelessWidget {
  const ExpandedCardView({
    super.key,
    this.height,
    // this.width = 250,
    this.border,
    this.margin,
    this.color,
    this.clipBehavior = Clip.none,
    this.radius = 20,
    this.boxShadow,
    this.constraints,
    this.child,
    this.alignment,
    this.padding = AppPadding.all20,
    this.borderRadius,
  });
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry padding;
  final BoxConstraints? constraints;
  final double? height;
  final double radius;
  final BoxBorder? border;
  // final double width;
  final List<BoxShadow>? boxShadow;
  final Widget? child;
  final Color? color;
  final Clip clipBehavior;
  final BorderRadiusGeometry? borderRadius;
  final AlignmentGeometry? alignment;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      clipBehavior: clipBehavior,
      padding: padding,
      margin: margin,
      constraints: constraints,
      height: height,
      // width: width,
      decoration: BoxDecoration(
          border: border,
          color: color ??
              (isWebAppBar(context)
                  ? Colors.white
                  : Theme.of(context).cardColor),
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
          boxShadow: boxShadow ?? []),
      child: child,
    );
  }
}
