import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:my_shop_v2/theme/app_theme.dart';

class ProductCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;
  final double borderRadius;

  const ProductCard({
    super.key,
    required this.title,
    this.isSelected = false,
    this.onTap,
    this.borderRadius = 15,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius.r),
      ),
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius.r),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.sm.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Product Image (always from assets/)
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SvgPicture.asset(
                      "assets/product.svg", 
                      height: 80.h,
                      fit: BoxFit.contain,
                    ),
                    if (isSelected)
                      Positioned(
                        top: AppSpacing.sm.h,
                        right: AppSpacing.sm.w,
                        child: Container(
                          padding: EdgeInsets.all(AppSpacing.xs.w),
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 18.sp,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              

              // Product Title
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.xs.h),
            ],
          ),
        ),
      ),
    );
  }
}
