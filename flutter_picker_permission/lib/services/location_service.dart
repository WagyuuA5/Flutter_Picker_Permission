import '../core/enums/app_permission_status.dart';
import '../models/location_result.dart';
import 'interfaces/i_location_service.dart';
import 'interfaces/i_permission_service.dart';

class LocationService implements ILocationService {
  final IPermissionService _permission;

  LocationService(this._permission);

  @override
  Future<LocationResult> getCurrentLocation() async {
    final status = await _permission.requestLocation();

    switch (status) {
      case AppPermissionStatus.permanentlyDenied:
        return const LocationResult(
          errorMessage:
              'Permission lokasi ditolak secara permanen. Buka Pengaturan untuk mengaktifkannya.',
        );
      case AppPermissionStatus.denied:
        return const LocationResult(errorMessage: 'Permission lokasi ditolak.');
      case AppPermissionStatus.granted:
        break;
    }

    await Future.delayed(const Duration(seconds: 1));

    return const LocationResult(
      latitude: -6.2088,
      longitude: 106.8456,
      address: 'Jl. Jend. Sudirman, Jakarta Pusat, DKI Jakarta 10220',
    );
  }
}
