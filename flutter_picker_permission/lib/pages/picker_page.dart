import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../services/image_picker_service.dart';
import '../services/location_service.dart';
import '../services/permission_service.dart';
import '../viewmodels/picker_viewmodel.dart';
import '../widgets/image_picker_widget.dart';
import '../widgets/image_source_bottom_sheet.dart';
import '../widgets/location_widget.dart';
import '../widgets/permission_info_widget.dart';
import '../widgets/section_header.dart';

class PickerPage extends StatefulWidget {
  const PickerPage({super.key});

  @override
  State<PickerPage> createState() => _PickerPageState();
}

class _PickerPageState extends State<PickerPage> {
  late final PickerViewModel _vm;

  @override
  void initState() {
    super.initState();
    final permissionService = PermissionService();
    _vm = PickerViewModel(
      imagePickerService: ImagePickerService(permissionService),
      locationService: LocationService(permissionService),
      permissionService: permissionService,
    );
    _vm.addListener(_onViewModelChange);
  }

  @override
  void dispose() {
    _vm.removeListener(_onViewModelChange);
    _vm.dispose();
    super.dispose();
  }

  void _onViewModelChange() {
    if (_vm.errorMessage != null) {
      _showSnackbar(_vm.errorMessage!, isError: true);
      _vm.consumeError();
    }
    if (_vm.successMessage != null) {
      _showSnackbar(_vm.successMessage!, isError: false);
      _vm.consumeSuccess();
    }
  }

  void _showSnackbar(String message, {required bool isError}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _showSourceSheet() {
    ImageSourceBottomSheet.show(
      context,
      onCamera: _vm.pickFromCamera,
      onGallery: _vm.pickFromGallery,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: AnimatedBuilder(
        animation: _vm,
        builder: (context, _) => _buildBody(),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      leading: Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.perm_media_rounded, color: AppColors.primary, size: 20),
        ),
      ),
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Picker & Permission'),
          Text(
            'Flutter Professional Demo',
            style: TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _buildImageSection(),
        const SizedBox(height: 28),
        _buildDivider(),
        const SizedBox(height: 28),
        _buildLocationSection(),
        const SizedBox(height: 28),
        _buildDivider(),
        const SizedBox(height: 28),
        const PermissionInfoWidget(),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Pilih Foto',
          subtitle: 'Dari kamera atau galeri perangkat',
          icon: Icons.photo_camera_rounded,
        ),
        const SizedBox(height: 16),
        ImagePickerWidget(
          pickedImage: _vm.pickedImage,
          onTap: _showSourceSheet,
          onClear: _vm.clearImage,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _vm.pickFromCamera,
                icon: const Icon(Icons.camera_alt_rounded, size: 18),
                label: const Text('Kamera'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _vm.pickFromGallery,
                icon: const Icon(Icons.photo_library_rounded, size: 18),
                label: const Text('Galeri'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'Lokasi GPS',
          subtitle: 'Koordinat dan alamat real-time',
          icon: Icons.location_on_rounded,
        ),
        const SizedBox(height: 16),
        LocationWidget(
          locationResult: _vm.locationResult,
          isLoading: _vm.isLoadingLocation,
          onGetLocation: _vm.getLocation,
          onClear: _vm.clearLocation,
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.border.withValues(alpha: 0.6))),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.border,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.border.withValues(alpha: 0.6))),
      ],
    );
  }
}
