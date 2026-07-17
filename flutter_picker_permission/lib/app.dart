import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'pages/picker_page.dart';

class PickerPermissionApp extends StatelessWidget {
  const PickerPermissionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Picker & Permission',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const PickerPage(),
    );
  }
}
