import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'controllers/auth_controller.dart';
import 'controllers/character_controller.dart';
import 'controllers/favorites_controller.dart';
import 'services/remote_config_service.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await RemoteConfigService.init();
  Get.put(AuthController(), permanent: true);
  Get.put(CharacterController(), permanent: true);
  Get.put(FavoritesController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Character Explorer',
      theme: ThemeData(primarySwatch: Colors.green),
      home: Obx(() {
        return authController.user != null ? HomeScreen() : const AuthScreen();
      }),
    );
  }
}
