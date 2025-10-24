import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService extends ChangeNotifier {
  String? msg;
  String? token;
  DateTime? time;

  NotificationService() {
    init();
  }

  Future<void> init() async {
    await Firebase.initializeApp();

    FirebaseMessaging.onBackgroundMessage(background);

    await FirebaseMessaging.instance.requestPermission();

    token = await FirebaseMessaging.instance.getToken();
    debugPrint('token: $token');

    notifyListeners();

    FirebaseMessaging.onMessage.listen((RemoteMessage remoteMessage) {
      msg = remoteMessage.notification?.body;
      time = DateTime.now();
      notifyListeners();
    });
  }

  static Future<void> background(RemoteMessage remoteMessage) async {
    await Firebase.initializeApp();
  }
}
