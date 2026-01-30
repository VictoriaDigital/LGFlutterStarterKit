import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'services/ssh_service.dart';
import 'services/lg_service.dart';
import 'services/file_service.dart';
import 'services/settings_service.dart';
import 'screens/home_screen.dart';

/// Registers all services with GetIt for dependency injection.
Future<void> setupServices() async {
  final getIt = GetIt.instance;

  // Register services
  getIt.registerSingleton<SettingsService>(SettingsService());
  getIt.registerSingleton<SSHService>(SSHService());
  getIt.registerSingleton<FileService>(FileService());
  getIt.registerSingleton<LGService>(LGService());

  // Initialize settings (must be first)
  await getIt<SettingsService>().init();

  // Initialize SSH with stored settings
  getIt<SSHService>().init();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServices();
  runApp(const LGFlutterStarterKitApp());
}

class LGFlutterStarterKitApp extends StatelessWidget {
  const LGFlutterStarterKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LG Flutter Starter Kit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
