import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class PermissionInfoWidget extends StatefulWidget {
  const PermissionInfoWidget({super.key});

  @override
  State<PermissionInfoWidget> createState() => _PermissionInfoWidgetState();
}

class _PermissionInfoWidgetState extends State<PermissionInfoWidget> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.warningLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.warning.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.shield_outlined, size: 18, color: AppColors.warning),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Permission yang Diperlukan',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColors.onSurface,
                    ),
                  ),
                ),
                Icon(
                  _expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.onSurfaceVariant,
                ),
              ],
            ),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 250),
              crossFadeState: _expanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              firstChild: Column(
                children: [
                  const SizedBox(height: 14),
                  const Divider(height: 1, color: AppColors.warning),
                  const SizedBox(height: 14),
                  _PermissionItem(
                    icon: Icons.camera_alt_rounded,
                    permission: 'CAMERA',
                    description: 'Mengambil foto langsung dari kamera perangkat.',
                    platform: 'Android & iOS',
                  ),
                  const SizedBox(height: 10),
                  _PermissionItem(
                    icon: Icons.photo_library_rounded,
                    permission: 'READ_MEDIA_IMAGES',
                    description: 'Mengakses gambar dari galeri penyimpanan.',
                    platform: 'Android 13+ / Photo Library iOS',
                  ),
                  const SizedBox(height: 10),
                  _PermissionItem(
                    icon: Icons.gps_fixed_rounded,
                    permission: 'ACCESS_FINE_LOCATION',
                    description: 'Mendapatkan koordinat GPS yang akurat.',
                    platform: 'Android & iOS',
                  ),
                ],
              ),
              secondChild: const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionItem extends StatelessWidget {
  final IconData icon;
  final String permission;
  final String description;
  final String platform;

  const _PermissionItem({
    required this.icon,
    required this.permission,
    required this.description,
    required this.platform,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(icon, size: 18, color: AppColors.primary),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                permission,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                  color: AppColors.onSurface,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant, height: 1.4),
              ),
              const SizedBox(height: 2),
              Text(
                platform,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.warning,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
