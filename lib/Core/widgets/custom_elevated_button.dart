import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final Color? borderColor;
  final Widget? iconWidget;
  final MainAxisAlignment mainAxisAlignment;
  final double? height;
  final double? width;

  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.textStyle,
    this.borderColor,
    this.iconWidget,
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width:width?? double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor ?? theme.colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: borderColor ??
                  backgroundColor ?? theme.colorScheme.surface,
            ),
          ),
          padding: const EdgeInsets.symmetric(
            vertical: 16,
          ),
        ),
        child: iconWidget != null
            ? Row(
          mainAxisAlignment: mainAxisAlignment,
          children: [
            iconWidget!,
            const SizedBox(width: 8),
            Text(
              text,
              style: textStyle ??
                  theme.textTheme.labelLarge?.copyWith(
                    color: Colors.white,
                  ),
            ),
          ],
        )
            : Text(
          text,
          style: textStyle ??
              theme.textTheme.labelLarge?.copyWith(
                color: Colors.white,
              ),
        ),
      ),
    );
  }
}