import 'dart:io';
import 'package:file_picker/file_picker.dart';

class FilePick {
  static List<File>? selectedFile;

  static Future<List<File>?> selectFile(context, {String? title}) async {
    return null;

    // var v =
    //     await Sheet.showSheet(context, size: 0.3, widget: const PickOption());
    // if (v != null) {
    //   if (v == 1) {
    //     var imageFile = await PickImage.captureImage();
    //     if (imageFile != null) {
    //       selectedFile = [imageFile];
    //     }
    //     return selectedFile;
    //   } else if (v == 2) {
    //     var imageFiles = await PickImage.pickMultipleImages();
    //     selectedFile = imageFiles;
    //     return selectedFile;
    //   } else if (v == 3) {
    //     return await pickFiles(context);
    //   }
    // }
    // return null;
  }

  static Future<List<File>?> pickFiles(context) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: true,
    );

    if (result != null) {
      List<File> files = result.paths.map((path) => File(path!)).toList();
      return files;
    } else {
      return null;
    }
  }

  static Future<File?> pickFile(context,
      {List<String>? allowedExtensions}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowedExtensions: allowedExtensions,
      type: allowedExtensions != null ? FileType.custom : FileType.any,
    );

    if (result != null) {
      List<File> files = result.paths.map((path) => File(path!)).toList();
      return files.first;
    } else {
      return null;
    }
  }
}
