import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app_week4/core/widgets/CustomTextField.dart';
import '../../../core/utils/colors.dart';
import '../../../core/utils/text_styles.dart';

class TimeFieldSelection extends StatelessWidget {
  const TimeFieldSelection({
    super.key,
    required this.controller,
    required this.text,
    required this.onTap,
  });

  final TextEditingController controller;
  final String text;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyles.getBodyTextStyle(fontWeight: FontWeight.w500),
          ),
          Gap(6),
          CustomTextField(
            isReadOnly: true,
            controller: controller,
            onTap: onTap,
            isEnabled: true,
            suffixIcon: Icon(Icons.access_time_rounded),
          ),
        ],
      ),
    );
  }
}
