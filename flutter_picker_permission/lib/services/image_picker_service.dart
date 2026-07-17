import '../core/enums/app_permission_status.dart';
import '../models/picked_image_result.dart';
import 'interfaces/i_image_picker_service.dart';
import 'interfaces/i_permission_service.dart';

class ImagePickerService implements IImagePickerService {
  final IPermissionService _permission;

  ImagePickerService(this._permission);

  Future<PickedImageResult> _pick({
    required Future<AppPermissionStatus> Function() requestPermission,
    required String permissionDeniedMessage,
    required String permissionPermanentlyDeniedMessage,
  }) async {
    final status = await requestPermission();

    switch (status) {
      case AppPermissionStatus.permanentlyDenied:
        return PickedImageResult(errorMessage: permissionPermanentlyDeniedMessage);
      case AppPermissionStatus.denied:
        return PickedImageResult(errorMessage: permissionDeniedMessage);
      case AppPermissionStatus.granted:
        break;
    }

    await Future.delayed(const Duration(milliseconds: 300));
    return const PickedImageResult();
  }

  @override
  Future<PickedImageResult> pickFromCamera() => _pick(
        requestPermission: _permission.requestCamera,
        permissionDeniedMessage: 'Permission kamera ditolak.',
        permissionPermanentlyDeniedMessage:
            'Permission kamera ditolak secara permanen. Buka Pengaturan untuk mengaktifkannya.',
      );

  @override
  Future<PickedImageResult> pickFromGallery() => _pick(
        requestPermission: _permission.requestGallery,
        permissionDeniedMessage: 'Permission galeri ditolak.',
        permissionPermanentlyDeniedMessage:
            'Permission galeri ditolak secara permanen. Buka Pengaturan untuk mengaktifkannya.',
      );
}
