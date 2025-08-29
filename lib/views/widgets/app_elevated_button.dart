import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_shop_v2/views/widgets/app_text.dart';

class AppElevatedButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? fontSize;
  final Color? textColor;
  final bool? outlined; 

  const AppElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.fontSize,
    this.textColor,
    this.outlined,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ElevatedButton(
      onPressed: onPressed,
      child: AppText(
        text: text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: textColor ?? colorScheme.onPrimary,
        ),
        fontSize: fontSize ?? 18.sp,
        textAlign: TextAlign.center,
      ),
    );
  }
}
