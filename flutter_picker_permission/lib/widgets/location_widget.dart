import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../models/location_result.dart';

class LocationWidget extends StatelessWidget {
  final LocationResult? locationResult;
  final bool isLoading;
  final VoidCallback onGetLocation;
  final VoidCallback? onClear;

  const LocationWidget({
    super.key,
    required this.locationResult,
    required this.isLoading,
    required this.onGetLocation,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _LocationCard(
          locationResult: locationResult,
          isLoading: isLoading,
          onClear: onClear,
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: isLoading ? null : onGetLocation,
            icon: isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.my_location_rounded),
            label: Text(isLoading ? 'Mendapatkan Lokasi...' : 'Dapatkan Lokasi GPS'),
          ),
        ),
      ],
    );
  }
}

class _LocationCard extends StatelessWidget {
  final LocationResult? locationResult;
  final bool isLoading;
  final VoidCallback? onClear;

  const _LocationCard({
    required this.locationResult,
    required this.isLoading,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _getBorderColor()),
      ),
      child: _buildContent(),
    );
  }

  Color _getBackgroundColor() {
    if (isLoading) return AppColors.primaryLight;
    if (locationResult?.isSuccess == true) return AppColors.successLight;
    return AppColors.surfaceVariant;
  }

  Color _getBorderColor() {
    if (isLoading) return AppColors.primary.withValues(alpha: 0.3);
    if (locationResult?.isSuccess == true) return AppColors.success.withValues(alpha: 0.3);
    return AppColors.border;
  }

  Widget _buildContent() {
    if (isLoading) return const _LoadingState();
    if (locationResult != null && locationResult!.isSuccess) {
      return _SuccessState(result: locationResult!, onClear: onClear);
    }
    return const _EmptyState();
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
        ),
        SizedBox(width: 12),
        Text(
          'Mendapatkan lokasi GPS...',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class _SuccessState extends StatelessWidget {
  final LocationResult result;
  final VoidCallback? onClear;

  const _SuccessState({required this.result, this.onClear});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.location_on_rounded, color: AppColors.success, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Lokasi Ditemukan',
                    style: TextStyle(
                      color: AppColors.success,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    result.address ?? '-',
                    style: const TextStyle(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            if (onClear != null)
              GestureDetector(
                onTap: onClear,
                child: const Icon(Icons.close_rounded, size: 18, color: AppColors.onSurfaceVariant),
              ),
          ],
        ),
        const SizedBox(height: 10),
        const Divider(height: 1),
        const SizedBox(height: 10),
        Row(
          children: [
            _CoordinateBadge(
              label: 'LAT',
              value: result.latitude?.toStringAsFixed(6) ?? '-',
            ),
            const SizedBox(width: 8),
            _CoordinateBadge(
              label: 'LNG',
              value: result.longitude?.toStringAsFixed(6) ?? '-',
            ),
          ],
        ),
      ],
    );
  }
}

class _CoordinateBadge extends StatelessWidget {
  final String label;
  final String value;

  const _CoordinateBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$label ',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurfaceVariant,
              ),
            ),
            Flexible(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurface,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Icon(Icons.location_off_rounded, color: AppColors.onSurfaceVariant, size: 20),
        SizedBox(width: 10),
        Text(
          'Lokasi belum didapatkan',
          style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 14),
        ),
      ],
    );
  }
}
