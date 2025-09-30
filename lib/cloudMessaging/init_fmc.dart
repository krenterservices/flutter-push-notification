import 'package:firebase_messaging/firebase_messaging.dart';


Future<String?> _initFCM() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  // Request permission (Android 13+ requires runtime permission for notifications)
  await messaging.requestPermission();

  // Get device token
  String? fcmToken = await messaging.getToken();
  print("FCM Token: $fcmToken");
  /*setState(() {
    token = fcmToken;
  });*/

  // Foreground message listener
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print("Received message: ${message.notification?.title}");
  });

  // When app is opened via notification
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    print("Notification clicked!");
  });

  return fcmToken;
}
