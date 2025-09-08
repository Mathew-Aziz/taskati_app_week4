import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:taskati_app_week4/core/constants/app_assets.dart';
import 'package:taskati_app_week4/core/helpers/navigation.dart';
import 'package:taskati_app_week4/core/services/local_helper.dart';
import 'package:taskati_app_week4/core/utils/colors.dart';
import 'package:taskati_app_week4/features/home/screen/home_screen.dart';
import 'package:taskati_app_week4/features/upload/upload_screen.dart';

import '../../core/utils/text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();
    var isUpload = LocalHelper.getData(LocalHelper.kIsUpload) ?? false;
    Future.delayed(Duration(seconds: 3), () {
      pushReplacementTo(context, isUpload ? HomePage() : UploadScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(AppAssets.splashLogo, width: 200, height: 200),
            Text(
              "Taskati",
              textAlign: TextAlign.center,
              style: TextStyles.getTitleTextStyle(),
            ),
            SizedBox(height: 30),
            Text(
              "It's time to get organized",
              textAlign: TextAlign.center,
              style: TextStyles.getSubTitleTextStyle(),
            ),
          ],
        ),
      ),
    );
  }
}
