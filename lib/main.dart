import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:buffalotrailslots/core/audio/app_audio_service.dart';
import 'package:buffalotrailslots/core/theme/app_colors.dart';
import 'package:buffalotrailslots/features/onboarding/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize audio service
  await AppAudioService.instance.init();

  // Set preferred orientations (optional - can be removed if not needed)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buffalo Trail Slots',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}
