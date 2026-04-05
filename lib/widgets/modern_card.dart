import 'package:flutter/material.dart';
import 'package:weather_app/utils/constants.dart';

/// Một widget Card hiện đại với góc bo tròn và bóng đổ tùy chỉnh, được sử dụng làm nền cho các thành phần UI.
class ModernCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final Color? color;
  final List<BoxShadow>? boxShadow;
  final double? width;
  final double? height;

  const ModernCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 20.0,
    this.color,
    this.boxShadow,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color ?? AppColors.cardBackground,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: boxShadow ?? [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
