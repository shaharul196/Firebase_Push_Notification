import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_push_notification/app.dart';
import 'package:flutter/cupertino.dart';
import 'firebase_options.dart';
import 'ui/screens/fcm_push_notification.dart';

Future<void> main() async {
  final FCMService fcmService = FCMService();

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await FCMService().initialize();
  // print(await FCMService().getFcmToken());

  await fcmService.initialize();
  print(await fcmService.getFcmToken());
  await fcmService.onTokenRefresh();
  runApp(PushNotificationCheck());
}
