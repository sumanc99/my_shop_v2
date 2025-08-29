import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final TextStyle? style;
  final TextAlign textAlign;

  const AppText({
    super.key,
    required this.text,
    this.fontSize,
    this.style,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Text(
      text,
      style: (style ?? textTheme.bodyLarge)?.copyWith(
        fontSize: fontSize?.sp ?? 16.sp,
      ),
      textAlign: textAlign,
      // overflow: TextOverflow.ellipsis,
    );
  }
}
