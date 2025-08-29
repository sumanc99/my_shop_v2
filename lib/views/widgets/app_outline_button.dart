import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';

class AppOutlinedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? fontSize;
  final Color? textColor;
  final Color? outlineColor;

  const AppOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize,
    this.textColor,
    this.outlineColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: outlineColor ?? colorScheme.primary,
          width: 1.8,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.all(15.r),
      ),
      child: AppText(
        text: text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: textColor ?? outlineColor ?? colorScheme.primary,
            ),
        fontSize: fontSize ?? 18.sp,
        textAlign: TextAlign.center,
      ),
    );
  }
}
