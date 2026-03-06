// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Calculator';

  @override
  String get enterFirstNumber => 'Entrer first nomber';

  @override
  String get enterSecondNumber => 'Entrer second nomber';

  @override
  String get calculate => 'Calculer';

  @override
  String get result => 'Résult';

  @override
  String get chooseOperation => 'Choose operation';
}
