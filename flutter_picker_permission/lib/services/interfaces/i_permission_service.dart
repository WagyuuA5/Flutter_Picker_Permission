import '../../core/enums/app_permission_status.dart';

abstract class IPermissionService {
  Future<AppPermissionStatus> requestCamera();
  Future<AppPermissionStatus> requestGallery();
  Future<AppPermissionStatus> requestLocation();
  Future<bool> openAppSettings();
}
