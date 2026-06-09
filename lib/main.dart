import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/config/app_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase is optional. The app runs fully on in-memory data when it is not
  // configured (the default), so it works out of the box without any keys.
  if (AppConfig.useFirebase) {
    try {
      await Firebase.initializeApp();
    } catch (error) {
      debugPrint(
        'Firebase initialisation failed, continuing in-memory: $error',
      );
    }
  }

  runApp(const ProviderScope(child: SmartRestaurantApp()));
}
