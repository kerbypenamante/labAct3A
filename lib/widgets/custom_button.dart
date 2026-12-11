import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum CustomButtonType { elevated, outlined, text }

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonName,
    required this.onPressed,
    this.buttonType = CustomButtonType.elevated,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.icon,
    this.width,
    this.height,
  });

  final String buttonName;
  final VoidCallback onPressed;
  final CustomButtonType buttonType;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final IconData? icon;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final effectiveTextColor = textColor ?? Colors.white;
    final effectiveBackground = backgroundColor ?? const Color(0xFF6750A4);
    final child = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 18.sp, color: effectiveTextColor),
          SizedBox(width: 6.w),
        ],
        Text(
          buttonName,
          style: TextStyle(
            color: effectiveTextColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    final button = switch (buttonType) {
      CustomButtonType.elevated => ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackground,
          foregroundColor: effectiveTextColor,
        ),
        child: child,
      ),
      CustomButtonType.outlined => OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: effectiveTextColor,
          side: BorderSide(color: borderColor ?? effectiveBackground),
        ),
        child: child,
      ),
      CustomButtonType.text => TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(foregroundColor: effectiveTextColor),
        child: child,
      ),
    };

    return SizedBox(width: width, height: height ?? 40.h, child: button);
  }
}
