import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:renteasy_app/bindings/general_bindings.dart';
import 'package:renteasy_app/data/repositories/authentication/authentication_repository.dart';
import 'package:renteasy_app/features/authentication/screens/splash_screen.dart';
import 'package:renteasy_app/firebase_options.dart';
import 'package:renteasy_app/utilities/constants/colors.dart';

Future<void> main() async {
  // Ensure Flutter bindings are initialized before async calls
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetStorage local storage
  await GetStorage.init();

  // Initialize Firebase & AuthenticationRepository (handles screen redirection)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ).then((FirebaseApp value) => Get.put(AuthenticationRepository()));

  runApp(const RentEasyApp());
}

class RentEasyApp extends StatelessWidget {
  const RentEasyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp( // we are using getx controller that's why 
      title: "RentEasy",
      debugShowCheckedModeBanner: false,
      initialBinding: GeneralBindings(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.backgroundColor, 
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          scrolledUnderElevation: 0, // disables Material 3 color change when page scrolls
          surfaceTintColor: Colors.transparent, // prevents surface tint overlay on scroll
          backgroundColor: AppColors.appBarBg,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
