import '../../models/picked_image_result.dart';

abstract class IImagePickerService {
  Future<PickedImageResult> pickFromCamera();
  Future<PickedImageResult> pickFromGallery();
}
