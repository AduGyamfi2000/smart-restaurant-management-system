import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app_strings.dart';

/// Lightweight localization lookup backed by [AppStrings].
///
/// Resolves a key against the active language, falling back to English when a
/// translation is missing, and finally to the key itself.
class AppLocalizations {
  AppLocalizations(this.locale);

  final Locale locale;

  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('tw'),
    Locale('ga'),
    Locale('ee'),
    Locale('fr'),
  ];

  /// Human readable language names for a language picker.
  static const Map<String, String> languageNames = {
    'en': 'English',
    'tw': 'Twi',
    'ga': 'Ga',
    'ee': 'Ewe',
    'fr': 'Français',
  };

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  String _t(String key) {
    final lang = AppStrings.values[locale.languageCode];
    return lang?[key] ?? AppStrings.values['en']![key] ?? key;
  }

  String get appTitle => _t('appTitle');
  String get welcome => _t('welcome');
  String get email => _t('email');
  String get password => _t('password');
  String get name => _t('name');
  String get phone => _t('phone');
  String get role => _t('role');
  String get signIn => _t('signIn');
  String get signUp => _t('signUp');
  String get createAccount => _t('createAccount');
  String get forgotPassword => _t('forgotPassword');
  String get noAccount => _t('noAccount');
  String get haveAccount => _t('haveAccount');
  String get logout => _t('logout');
  String get home => _t('home');
  String get menu => _t('menu');
  String get cart => _t('cart');
  String get orders => _t('orders');
  String get search => _t('search');
  String get featured => _t('featured');
  String get popularMeals => _t('popularMeals');
  String get recommended => _t('recommended');
  String get promotions => _t('promotions');
  String get addToCart => _t('addToCart');
  String get placeOrder => _t('placeOrder');
  String get subtotal => _t('subtotal');
  String get tax => _t('tax');
  String get discount => _t('discount');
  String get total => _t('total');
  String get emptyCart => _t('emptyCart');
  String get orderPlaced => _t('orderPlaced');
  String get trackOrder => _t('trackOrder');
  String get prepTime => _t('prepTime');
  String get calories => _t('calories');
  String get ingredients => _t('ingredients');
  String get unavailable => _t('unavailable');
  String get kitchenDashboard => _t('kitchenDashboard');
  String get waiterDashboard => _t('waiterDashboard');
  String get comingSoon => _t('comingSoon');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => AppLocalizations.supportedLocales.any(
    (supported) => supported.languageCode == locale.languageCode,
  );

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(AppLocalizations(locale));

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
