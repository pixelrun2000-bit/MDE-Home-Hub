import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/state/home_state.dart';
import '../core/theme/app_theme.dart';
import '../features/splash/presentation/splash_screen.dart';

class MdeHomeApp extends StatelessWidget {
  const MdeHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeState(),
      child: MaterialApp(
        title: 'MDE Home',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const SplashScreen(),
      ),
    );
  }
}
