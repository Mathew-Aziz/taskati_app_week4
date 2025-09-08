import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskati_app_week4/core/constants/app_assets.dart';
import 'package:taskati_app_week4/core/services/local_helper.dart';
import 'package:taskati_app_week4/core/widgets/CustomTextField.dart';
import 'package:taskati_app_week4/core/widgets/main_button.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app_week4/features/home/screen/home_screen.dart';

import '../../core/helpers/dialogs.dart';
import '../../core/helpers/navigation.dart';
import '../../core/utils/colors.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String? imagePath;
  var nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double deviceWidth = MediaQuery.of(context).size.width;

    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              if (imagePath != null && nameController.text.isNotEmpty) {
                LocalHelper.cacheData(LocalHelper.kName, nameController.text);
                LocalHelper.cacheData(LocalHelper.kImage, imagePath);
                if ((LocalHelper.getData(LocalHelper.kImage) != null) &&
                    (LocalHelper.getData(LocalHelper.kName) != null)) {
                  LocalHelper.cacheData(LocalHelper.kIsUpload, true);
                  pushReplacementTo(context, HomePage());
                } else {
                  showErrorDialog(context, "Please try again!");
                }
              } else if (imagePath != null && nameController.text.isEmpty) {
                showErrorDialog(context, 'Please enter your name');
              } else if (imagePath == null && nameController.text.isNotEmpty) {
                showErrorDialog(context, 'Please upload your profile image');
              } else {
                showErrorDialog(
                  context,
                  'Please enter your name and upload your profile image',
                );
              }
            },
            child: Text("Done"),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 80,
                    backgroundColor: AppColors.purpleColor,
                    backgroundImage: imagePath != null
                        ? FileImage(File(imagePath ?? '')) as ImageProvider
                        : AssetImage(AppAssets.emptyProfile),
                  ),
                ),
                const Gap(15),

                MainButton(
                  text: "Upload from Camera",
                  width: deviceWidth * 0.6,
                  onPressed: () {
                    uploadImage(true);
                  },
                ),
                const Gap(10),
                MainButton(
                  text: "Upload from Gallery",
                  width: deviceWidth * 0.6,
                  onPressed: () {
                    uploadImage(false);
                  },
                ),
                Gap(20),
                Divider(thickness: 1),
                Gap(20),
                CustomTextField(
                  text: "Enter your Name",
                  controller: nameController,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  uploadImage(bool isCamera) async {
    await ImagePicker()
        .pickImage(source: isCamera ? ImageSource.camera : ImageSource.gallery)
        .then((picker) {
          if (picker != null) {
            setState(() {
              imagePath = picker.path;
            });
          }
        });
    await LocalHelper.cacheData(LocalHelper.kImage, imagePath);
    //if (mounted) Navigator.pop(context);
  }
}
