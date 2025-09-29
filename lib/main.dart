import 'package:flutter/material.dart';
import 'home.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/destination/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _title = 'Push Notification';
  Locale _locale = const Locale('en'); // Default language

  int _parentCounter = 0;


  void setLocale(Locale newLocale) {
    setState(() {
      _locale = newLocale;
    });
  }

  void _incrementParentCounter() {
    setState(() {
      _parentCounter++;
      if(_parentCounter > 10 ) {
        _title = 'Ani > 10:';
      }

    });
  }

  void _onChangeLocale(locale) {
    print('locale $locale');
    setState(() {
      _locale = Locale(locale);
    });
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('en'), // English
        Locale('es'), // Spanish
      ],
      locale: _locale,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage(title: '$_title $_parentCounter $_locale', onChangeLocale: _onChangeLocale, onParentCounterIncrement: _incrementParentCounter),
    );
  }
}

