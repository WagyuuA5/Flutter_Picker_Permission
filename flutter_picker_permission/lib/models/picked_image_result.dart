import 'dart:io';

class PickedImageResult {
  final File? file;
  final String? errorMessage;

  const PickedImageResult({this.file, this.errorMessage});

  bool get isSuccess => file != null;
  bool get isCancelled => file == null && errorMessage == null;
  bool get hasError => errorMessage != null;
}
