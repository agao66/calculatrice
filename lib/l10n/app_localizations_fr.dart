// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Calculatrice';

  @override
  String get enterFirstNumber => 'Entrer first nomber';

  @override
  String get enterSecondNumber => 'Entrer second nomber';

  @override
  String get calculate => 'Calculer';

  @override
  String get result => 'Résultat';

  @override
  String get chooseOperation => 'Choisir une opération';
}
