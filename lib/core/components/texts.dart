import 'package:flutter/material.dart';

// -----------------------------
// ✅ Base CustomText Widget
// -----------------------------

class CustomText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final EdgeInsetsGeometry? padding;
  final List<Shadow>? shadows;

  const CustomText(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.padding,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: TextStyle(
          shadows: shadows,
          fontFamily: 'Poppins',
          fontSize: fontSize ?? 14,
          fontWeight: fontWeight ?? FontWeight.w400,
          color: color ?? theme.textTheme.bodyMedium?.color,
          decoration: decoration ?? TextDecoration.none,
        ),
      ),
    );
  }
}

// -----------------------------
// ✅ Specialized Text Widgets
// -----------------------------

// Main heading
class TitleText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? padding;

  const TitleText(this.text,
      {super.key, this.color, this.textAlign, this.padding});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: color,
      textAlign: textAlign,
      padding: padding,
    );
  }
}

// Subheading
class SubTitleText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? padding;

  const SubTitleText(this.text,
      {super.key, this.color, this.textAlign, this.padding});

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: color,
      textAlign: textAlign,
      padding: padding,
    );
  }
}

// Body text
class BodyText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;

  const BodyText(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.padding,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: fontSize ?? 14,
      fontWeight: FontWeight.w400,
      color: color,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      padding: padding,
    );
  }
}

// Description or small text
class DescriptionText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;

  const DescriptionText(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.padding,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: fontSize ?? 12,
      fontWeight: FontWeight.w400,
      color: color ?? Colors.grey,
      textAlign: textAlign,
      padding: padding,
    );
  }
}

// Example: smaller heading
class SmallTitleText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? padding;
  final double? fontSize;

  const SmallTitleText(
    this.text, {
    super.key,
    this.color,
    this.textAlign,
    this.padding,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return CustomText(
      text,
      fontSize: fontSize ?? 16,
      fontWeight: FontWeight.w500,
      color: color,
      textAlign: textAlign,
      padding: padding,
    );
  }
}
