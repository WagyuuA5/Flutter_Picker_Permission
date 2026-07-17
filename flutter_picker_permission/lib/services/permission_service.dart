import '../core/enums/app_permission_status.dart';
import 'interfaces/i_permission_service.dart';

class PermissionService implements IPermissionService {
  final _granted = <String>{};

  Future<AppPermissionStatus> _request(String key) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _granted.add(key);
    return AppPermissionStatus.granted;
  }

  @override
  Future<AppPermissionStatus> requestCamera() => _request('camera');

  @override
  Future<AppPermissionStatus> requestGallery() => _request('gallery');

  @override
  Future<AppPermissionStatus> requestLocation() => _request('location');

  @override
  Future<bool> openAppSettings() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return true;
  }
}
