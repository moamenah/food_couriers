import 'package:flutter/material.dart';

class CustomElevatedButton extends StatelessWidget {
  final VoidCallback onPressed; // الدالة اللي هتشتغل لما تدوس الزرار
  final String text; // نص الزرار
  final bool icon; // هل فيه أيقونة جنب النص ولا لأ؟
  final Widget? iconWidget; // الأيقونة نفسها لو فيه
  final MainAxisAlignment? mainAxisAlignment; // محاذاة الأيقونة والنص

  // اختياري: لو عايز تغير أي حاجة عن Theme
  final Color? backgroundColor; // لون الخلفية
  final Color? textColor;       // لون النص
  final Color? borderColor;// لون الحدود
  //////////////////////////////////
  final double? height;
  final double? width;


  const CustomElevatedButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.icon = false,
    this.iconWidget,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    //todo=> hena bna5od defult style from Theme =>> dh ya3ni ay change x theme ay elevated_button will change
    final themeStyle = Theme.of(context).elevatedButtonTheme.style;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: themeStyle?.copyWith(
          backgroundColor: backgroundColor != null
              ? MaterialStateProperty.all(backgroundColor)
              : null,
          foregroundColor: textColor != null
              ? MaterialStateProperty.all(textColor)
              : null,
          side: borderColor != null
              ? MaterialStateProperty.all(BorderSide(color: borderColor!))
              : null,
        ),
        child: icon && iconWidget != null
            ? Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: mainAxisAlignment!,
          children: [
            iconWidget!,
            const SizedBox(width: 8),
            Text(text),
          ],
        )
            : Text(text),
      ),
    );
  }
}
//todo: in flutter (elevated_button - TextButton - OutlinedButton ) =>> shakl el button aw el prees byt8ir 3la hasb ?
//todo ::
// عادي (normal)
// مضغوط (pressed)
// ماوس فوقه (hovered)
// معطل (disabled
//todo:  btd myb2a x color thabt ☺ flutter x widget ( MaterialStateProperty<Color> )...
///MaterialStateProperty.all(backgroundColor) .. keda kolo the sam background .. hata lw hovered.
//todo:  type lw 3awz chage color 3la hasb state ? instead of all =>> MaterialStateProperty.resolveWith
///backgroundColor: MaterialStateProperty.resolveWith((states) {
//   if (states.contains(MaterialState.pressed)) return Colors.red;
//   if (states.contains(MaterialState.disabled)) return Colors.grey;
//   return Colors.green; // default
// }),
//todo: ✅ خلاصة
// todo: MaterialStateProperty.all(color) → كل الحالات نفس اللون
//todo:  MaterialStateProperty.resolveWith(...) → تقدر تتحكم باللون حسب كل حالة
//********************************************************************************
