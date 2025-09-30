import 'dart:convert';
import 'package:http/http.dart' as http;

class FCMService {
  // Replace with your Firebase server key
  static const String _serverKey = "88d2a407b88450f0f8c405ba896402bc3ad914a9";
  static const String _fcmUrl = "https://fcm.googleapis.com/fcm/send";

  /// Send notification to a single device
  static Future<void> sendToDevice({
    required String token,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_fcmUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "key=$_serverKey",
        },
        body: jsonEncode({
          "to": token,
          "notification": {
            "title": title,
            "body": body,
            "sound": "default",
          },
          "data": data ?? {},
        }),
      );

      if (response.statusCode == 200) {
        print("✅ Push sent successfully!");
      } else {
        print("❌ Failed with status: ${response.statusCode}");
        print("Response: ${response.body}");
      }
    } catch (e) {
      print("⚠️ Error sending FCM: $e");
    }
  }

  /// Send notification to multiple devices
  static Future<void> sendToMultiple({
    required List<String> tokens,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(_fcmUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "key=$_serverKey",
        },
        body: jsonEncode({
          "registration_ids": tokens,
          "notification": {
            "title": title,
            "body": body,
            "sound": "default",
          },
          "data": data ?? {},
        }),
      );

      if (response.statusCode == 200) {
        print("✅ Push sent to multiple devices!");
      } else {
        print("❌ Failed with status: ${response.statusCode}");
        print("Response: ${response.body}");
      }
    } catch (e) {
      print("⚠️ Error sending multiple FCM: $e");
    }
  }
}
