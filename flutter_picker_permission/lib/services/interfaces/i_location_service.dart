import '../../models/location_result.dart';

abstract class ILocationService {
  Future<LocationResult> getCurrentLocation();
}
