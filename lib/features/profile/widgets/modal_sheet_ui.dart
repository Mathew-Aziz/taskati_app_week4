import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskati_app_week4/core/widgets/CustomTextField.dart';
import 'package:taskati_app_week4/core/widgets/main_button.dart';

import '../../../core/services/local_helper.dart';

class ImageModalUI extends StatefulWidget {
  const ImageModalUI({super.key});

  @override
  State<ImageModalUI> createState() => _ImageModalUIState();
}

class _ImageModalUIState extends State<ImageModalUI> {
  String? imagePath;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MainButton(
            text: "Upload from Camera",
            height: 50,
            onPressed: () {
              uploadImage(true);
            },
          ),
          Gap(15),
          MainButton(
            text: "Upload from Gallery",
            height: 50,
            onPressed: () {
              uploadImage(false);
            },
          ),
        ],
      ),
    );
  }

  uploadImage(bool isCamera) async {
    final picker = await ImagePicker().pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (picker != null) {
      setState(() {
        imagePath = picker.path;
      });
      await LocalHelper.cacheData(LocalHelper.kImage, imagePath);
      // close bottom sheet after saving
      if (mounted) Navigator.pop(context);
    }
  }
}

class NameModalUI extends StatefulWidget {
  const NameModalUI({super.key});

  @override
  State<NameModalUI> createState() => _NameModalUIState();
}

class _NameModalUIState extends State<NameModalUI> {
  var nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextField(
            text: "Enter your name",
            maxLines: 2,
            controller: nameController,
          ),
          Gap(15),
          MainButton(
            text: "Update your name",
            height: 50,
            onPressed: () {
              LocalHelper.cacheData(LocalHelper.kName, nameController.text);
              if (mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
