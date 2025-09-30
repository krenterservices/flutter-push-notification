import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'widgets/homepage/app_bar.dart';
import 'widgets/homepage/drawer.dart';
import 'l10n/destination/app_localizations.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.onChangeLocale, required this.onParentCounterIncrement});

  // State management values can be set from the parent and parents methods can be called passed here
  final String title;
  final dynamic onChangeLocale;
  final VoidCallback onParentCounterIncrement;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  int _childCounter = 0;
  String? token;

  @override
  void initState() {
    super.initState();
    _initFCM();
  }

  void _initFCM() async {
    await Firebase.initializeApp(name: 'KRenterFireStore', options: DefaultFirebaseOptions.currentPlatform).catchError((error) {
      print(" Firebase.initializeApp| error: $error");
      return error;
    });
    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Request permission (Android 13+ requires runtime permission for notifications)
    await messaging.requestPermission();

    // Get device token
    String? fcmToken = await messaging.getToken();
    print("FCM Token: $fcmToken");
    setState(() {
      token = fcmToken;
    });

    // Foreground message listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Received message: ${message.notification?.title}");
    });

    // When app is opened via notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print("Notification clicked!");
    });
  }

  void _incrementChildCounter() {
    setState(() {
      _childCounter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: appBar(context, widget.title, widget.onChangeLocale),
      drawer: appDrawer(context),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
                AppLocalizations.of(context)!.buttonPressedMessage(_childCounter),
                style: Theme.of(context).textTheme.headlineMedium
            ),
            Text(
              '$_childCounter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
        _incrementChildCounter(); // Update child's state
        widget.onChangeLocale('es'); // Call parent's callback
        widget.onParentCounterIncrement(); // Call parent's callback
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
