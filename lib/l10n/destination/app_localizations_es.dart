// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String title(Object count) {
    return '¡Hola Mundo! $count';
  }

  @override
  String buttonPressedMessage(Object count) {
    return 'Has pulsado el botón muchas veces:$count';
  }

  @override
  String get helloWorld => '¡Hola Mundo!';
}
