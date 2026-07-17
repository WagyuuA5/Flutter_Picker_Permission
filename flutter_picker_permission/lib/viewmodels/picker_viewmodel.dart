import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/location_result.dart';
import '../services/interfaces/i_image_picker_service.dart';
import '../services/interfaces/i_location_service.dart';
import '../services/interfaces/i_permission_service.dart';

enum PickerViewState { idle, loadingLocation }

class PickerViewModel extends ChangeNotifier {
  final IImagePickerService _imagePickerService;
  final ILocationService _locationService;
  final IPermissionService _permissionService;

  PickerViewModel({
    required IImagePickerService imagePickerService,
    required ILocationService locationService,
    required IPermissionService permissionService,
  })  : _imagePickerService = imagePickerService,
        _locationService = locationService,
        _permissionService = permissionService;

  File? _pickedImage;
  LocationResult? _locationResult;
  PickerViewState _state = PickerViewState.idle;
  String? _errorMessage;
  String? _successMessage;

  File? get pickedImage => _pickedImage;
  LocationResult? get locationResult => _locationResult;
  PickerViewState get state => _state;
  bool get isLoadingLocation => _state == PickerViewState.loadingLocation;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;
  bool get hasImage => _pickedImage != null;

  Future<void> pickFromCamera() async {
    final result = await _imagePickerService.pickFromCamera();
    if (result.hasError) {
      _setError(result.errorMessage!);
    } else if (result.isSuccess) {
      _pickedImage = result.file;
      _setSuccess('Foto berhasil diambil dari kamera.');
    }
  }

  Future<void> pickFromGallery() async {
    final result = await _imagePickerService.pickFromGallery();
    if (result.hasError) {
      _setError(result.errorMessage!);
    } else if (result.isSuccess) {
      _pickedImage = result.file;
      _setSuccess('Foto berhasil dipilih dari galeri.');
    }
  }

  Future<void> getLocation() async {
    _state = PickerViewState.loadingLocation;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();

    final result = await _locationService.getCurrentLocation();
    _state = PickerViewState.idle;

    if (result.isSuccess) {
      _locationResult = result;
      _setSuccess('Lokasi berhasil didapatkan.');
    } else {
      _setError(result.errorMessage ?? 'Gagal mendapatkan lokasi.');
    }
  }

  Future<void> openAppSettings() async {
    await _permissionService.openAppSettings();
  }

  void clearImage() {
    _pickedImage = null;
    notifyListeners();
  }

  void clearLocation() {
    _locationResult = null;
    notifyListeners();
  }

  void consumeError() {
    _errorMessage = null;
    notifyListeners();
  }

  void consumeSuccess() {
    _successMessage = null;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _setSuccess(String message) {
    _successMessage = message;
    notifyListeners();
  }
}
