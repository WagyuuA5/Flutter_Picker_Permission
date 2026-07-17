class LocationResult {
  final double? latitude;
  final double? longitude;
  final String? address;
  final String? errorMessage;

  const LocationResult({
    this.latitude,
    this.longitude,
    this.address,
    this.errorMessage,
  });

  bool get isSuccess => latitude != null && longitude != null;
  bool get hasError => errorMessage != null;

  String get formattedCoordinates =>
      'Lat: ${latitude?.toStringAsFixed(6)}, Lng: ${longitude?.toStringAsFixed(6)}';
}
