import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:talaby_dashboard/core/utils/app_colors.dart';
import 'package:talaby_dashboard/core/utils/app_text_styles.dart';
import 'package:talaby_dashboard/core/utils/sizes.dart';

class MainButton extends StatelessWidget {
  const MainButton({
    super.key,
    this.onPressed,
    required this.label,
    this.width,
    this.height = Sizes.s50,
    this.backgroundColor,
    this.textColor,
    this.image,
    this.imageColor,
    this.borderColor,
    this.textStyle,
    this.reverse = false,
    this.elevation,
    this.icon,
    this.padingVerticle,
    this.borderRadius,
  });

  final void Function()? onPressed;
  final String label;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final String? image;
  final Color? imageColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final double? elevation;
  final bool reverse;
  final Icon? icon;
  final double? padingVerticle;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius ?? Sizes.s18),
          gradient: backgroundColor == null
              ? const LinearGradient(
                  colors: [Color(0xff248CF5), Color(0xff0073E6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            elevation: elevation,
            shadowColor: AppColors.transparent,
            backgroundColor: backgroundColor ?? Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? Sizes.s10),
              side: BorderSide(color: borderColor ?? Colors.transparent),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: Sizes.s22,
              vertical: padingVerticle ?? Sizes.s5,
            ),
          ),
          onPressed: onPressed,
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final iconWidget = icon != null
        ? Icon(icon!.icon, color: icon!.color, size: icon!.size)
        : null;

    final imageWidget =
        image != null ? SvgPicture.asset(image!, color: imageColor) : null;

    final leadingWidget = imageWidget ?? iconWidget;

    if (leadingWidget == null) {
      return Text(
        label,
        style: textStyle ??
            AppTextStyles.style14W400.copyWith(
              color: textColor ?? AppColors.white,
            ),
      );
    }

    final labelText = Flexible(
      child: Text(
        label,
        style: textStyle ??
            AppTextStyles.style14W400.copyWith(
              color: textColor ?? AppColors.white,
              fontWeight: FontWeight.w700,
              overflow: TextOverflow.ellipsis,
            ),
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      textDirection: TextDirection.ltr,
      children: reverse
          ? [labelText, Gap(Sizes.s10.w), leadingWidget]
          : [leadingWidget, Gap(Sizes.s10.w), labelText],
    );
  }
}
