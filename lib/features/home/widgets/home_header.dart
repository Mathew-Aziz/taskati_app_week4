import 'dart:io';

import 'package:flutter/material.dart';
import 'package:taskati_app_week4/core/helpers/navigation.dart';
import 'package:taskati_app_week4/core/services/local_helper.dart';
import 'package:taskati_app_week4/features/profile/profile_screen.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/utils/colors.dart';
import '../../../core/utils/text_styles.dart';

class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello ,${(LocalHelper.getData(LocalHelper.kName) as String).split(' ').first}",
                style: TextStyles.getTitleTextStyle(
                  color: AppColors.purpleColor,
                  fontSize: 20,
                ),
              ),
              Text("Have a nice day", style: TextStyles.getSubTitleTextStyle()),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            pushTo(context, ProfileScreen());
          },
          child: CircleAvatar(
            radius: 26,
            backgroundColor: AppColors.purpleColor,
            child: CircleAvatar(
              radius: 24,
              backgroundImage: LocalHelper.getData(LocalHelper.kImage) != null
                  ? FileImage(File(LocalHelper.getData(LocalHelper.kImage)))
                  : AssetImage(AppAssets.emptyProfile),
            ),
          ),
        ),
      ],
    );
  }
}
