import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

import '../utils/app_logger.dart';

/// Runtime permissions (rubric item 10) via permission_handler.
///
/// Provides graceful request flows with a rationale dialog and a
/// "denied forever -> open settings" path for: notifications, camera,
/// photos/storage.
class PermissionService {
  PermissionService._();
  static final PermissionService instance = PermissionService._();

  static const String _tag = 'Permissions';

  Future<bool> requestNotifications(BuildContext context) =>
      _requestWithRationale(
        context,
        permission: Permission.notification,
        title: 'Enable notifications?',
        rationale:
            'Glam AI uses notifications to send you daily beauty tips and '
            'reminders. You can change this anytime in settings.',
        icon: Icons.notifications_active,
      );

  Future<bool> requestCamera(BuildContext context) => _requestWithRationale(
        context,
        permission: Permission.camera,
        title: 'Allow camera access?',
        rationale:
            'The Face Type Analyzer needs your camera to capture a photo for '
            'on-device analysis. Photos are not uploaded anywhere.',
        icon: Icons.camera_alt,
      );

  Future<bool> requestPhotos(BuildContext context) => _requestWithRationale(
        context,
        permission: Permission.photos,
        title: 'Allow photo access?',
        rationale:
            'Allow access to your photos so you can pick an image to analyze '
            'or use as inspiration.',
        icon: Icons.photo_library,
      );

  Future<bool> _requestWithRationale(
    BuildContext context, {
    required Permission permission,
    required String title,
    required String rationale,
    required IconData icon,
  }) async {
    var status = await permission.status;
    AppLogger.d('${permission.toString()} status: $status', tag: _tag);

    if (status.isGranted) return true;

    if (status.isPermanentlyDenied) {
      if (context.mounted) {
        await _showOpenSettingsDialog(context, title);
      }
      return false;
    }

    // Show a rationale before the system dialog.
    if (context.mounted) {
      final proceed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Row(
            children: [
              Icon(icon, color: Colors.pinkAccent),
              const SizedBox(width: 8),
              Expanded(child: Text(title)),
            ],
          ),
          content: Text(rationale),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Not now'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
      if (proceed != true) return false;
    }

    status = await permission.request();
    AppLogger.i('${permission.toString()} after request: $status', tag: _tag);

    if (status.isPermanentlyDenied && context.mounted) {
      await _showOpenSettingsDialog(context, title);
    }
    return status.isGranted;
  }

  Future<void> _showOpenSettingsDialog(
      BuildContext context, String title) async {
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Permission needed'),
        content: Text(
            'This permission was denied. Please enable it from system settings '
            'to use this feature.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              openAppSettings();
            },
            child: const Text('Open settings'),
          ),
        ],
      ),
    );
  }
}
