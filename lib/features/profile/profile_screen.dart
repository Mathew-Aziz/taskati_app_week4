import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app_week4/core/utils/colors.dart';
import 'package:taskati_app_week4/features/profile/widgets/modal_sheet_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/services/local_helper.dart';
import '../../core/utils/text_styles.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: TextStyles.getBodyTextStyle(
            color: AppColors.purpleColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              bool isDark = LocalHelper.getData(LocalHelper.kIsDark) ?? false;
              LocalHelper.cacheData(LocalHelper.kIsDark, !isDark);
              setState(() {});
            },
            icon: Icon(Icons.light_mode),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  GestureDetector(
                    onTap: () async {
                      await showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return ImageModalUI();
                        },
                      );
                      setState(() {});
                    },
                    child: CircleAvatar(
                      radius: 56,
                      backgroundColor: AppColors.purpleColor,
                      child: CircleAvatar(
                        radius: 54,
                        backgroundImage:
                            LocalHelper.getData(LocalHelper.kImage) != null
                            ? FileImage(
                                File(LocalHelper.getData(LocalHelper.kImage)),
                              )
                            : AssetImage(AppAssets.emptyProfile),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 90,
                    bottom: 0,
                    left: 80,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.camera_alt,
                        color: AppColors.purpleColor,
                      ),
                    ),
                  ),
                ],
              ),
              Gap(20),
              Divider(color: AppColors.purpleColor),
              Gap(10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocalHelper.getData(LocalHelper.kName),
                    style: TextStyles.getBodyTextStyle(
                      color: AppColors.purpleColor,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.edit_outlined,
                      color: AppColors.purpleColor,
                    ),
                    onPressed: () async {
                      await showModalBottomSheet(
                        context: context,
                        builder: (context) {
                          return NameModalUI();
                        },
                      );
                      setState(() {});
                    },
                    style: ButtonStyle(
                      side: WidgetStateProperty.all(
                        BorderSide(color: AppColors.purpleColor, width: 1),
                      ),
                      shape: WidgetStateProperty.all(CircleBorder()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
