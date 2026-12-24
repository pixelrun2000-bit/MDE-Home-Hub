import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/shell/presentation/home_shell.dart';

class MdeHomeApp extends StatelessWidget {
  const MdeHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MDE Home',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: const HomeShell(),
    );
  }
}
