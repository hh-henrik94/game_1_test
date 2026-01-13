import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:buffalotrailslots/core/audio/app_audio_service.dart';
import 'package:buffalotrailslots/core/storage/app_storage_service.dart';
import 'package:buffalotrailslots/core/theme/app_colors.dart';
import 'package:buffalotrailslots/features/home/home_page.dart';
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
      home: const AppRouter(),
    );
  }
}

/// Router widget that decides whether to show onboarding or home.
class AppRouter extends StatefulWidget {
  const AppRouter({super.key});

  @override
  State<AppRouter> createState() => _AppRouterState();
}

class _AppRouterState extends State<AppRouter> {
  bool _isLoading = true;
  bool _showOnboarding = true;

  @override
  void initState() {
    super.initState();
    _checkOnboardingStatus();
  }

  Future<void> _checkOnboardingStatus() async {
    final isCompleted = await AppStorageService.isOnboardingCompleted();
    if (mounted) {
      setState(() {
        _showOnboarding = !isCompleted;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      // Show loading screen while checking onboarding status
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return _showOnboarding ? const OnboardingScreen() : const HomePage();
  }
}
