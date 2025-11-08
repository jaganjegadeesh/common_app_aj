import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '/theme/theme.dart';

class PickOption extends StatelessWidget {
  final bool uploadDoc;
  const PickOption({super.key, this.uploadDoc = false});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 15, bottom: 15, right: 15),
        child: ListView(
          primary: false,
          shrinkWrap: true,
          children: [
            ListTile(
              onTap: () {
                Navigator.pop(context, 1);
              },
              title: const Text(
                "Camera",
                style: TextStyle(color: AppColors.black),
              ),
              leading: const Icon(Iconsax.camera),
            ),
            ListTile(
              onTap: () {
                Navigator.pop(context, 2);
              },
              title: const Text(
                "Gallery",
                style: TextStyle(color: AppColors.black),
              ),
              leading: const Icon(Iconsax.gallery),
            ),
            if (uploadDoc)
              ListTile(
                onTap: () {
                  Navigator.pop(context, 3);
                },
                title: const Text(
                  "Document",
                  style: TextStyle(color: AppColors.black),
                ),
                leading: const Icon(Iconsax.gallery),
              ),
          ],
        ),
      ),
    );
  }
}
