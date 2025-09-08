import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/text_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.text,
    this.width,
    this.height,
    this.suffixIcon,
    this.controller,
    this.maxLines,
    this.isEnabled,
    this.onTap,
    this.isReadOnly,
    this.validator,
  });
  final String? text;
  final double? width;
  final double? height;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final int? maxLines;
  final bool? isEnabled;
  final bool? isReadOnly;

  final Function()? onTap;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return SizedBox(
      width: width ?? double.infinity,
      child: TextFormField(
        validator: validator,
        readOnly: isReadOnly ?? false,
        onTap: onTap,
        enabled: isEnabled ?? true,
        maxLines: maxLines ?? 1,
        controller: controller,
        style: TextStyles.getBodyTextStyle(fontSize: 14),
        decoration: InputDecoration(
          suffixIcon: suffixIcon,
          contentPadding: EdgeInsets.all(8),
          hintText: text,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.greyColor),
        ),
      ),
    );
  }
}
