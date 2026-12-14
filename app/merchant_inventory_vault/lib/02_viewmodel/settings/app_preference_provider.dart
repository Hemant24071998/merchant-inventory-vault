import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppLanguage { english, hindi, polish }

enum AppCurrency { inr, pln, usd }

extension AppLanguageLabel on AppLanguage {
  String get label {
    switch (this) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.hindi:
        return 'हिन्दी';
      case AppLanguage.polish:
        return 'Polski';
    }
  }
}

extension AppCurrencyLabel on AppCurrency {
  String get label {
    switch (this) {
      case AppCurrency.inr:
        return 'INR (₹) - Indian Rupee';
      case AppCurrency.pln:
        return 'PLN (zł) - Polish Złoty';
      case AppCurrency.usd:
        return 'USD (\$) - US Dollar';
    }
  }
}

class AppPreferences {
  final AppLanguage language;
  final AppCurrency currency;

  const AppPreferences({
    this.language = AppLanguage.english,
    this.currency = AppCurrency.inr,
  });

  AppPreferences copyWith({AppLanguage? language, AppCurrency? currency}) {
    return AppPreferences(
      language: language ?? this.language,
      currency: currency ?? this.currency,
    );
  }
}

class AppPreferencesNotifier extends Notifier<AppPreferences> {
  @override
  AppPreferences build() {
    return const AppPreferences();
  }

  void changeLanguage(AppLanguage language) {
    state = state.copyWith(language: language);
  }

  void changeCurrency(AppCurrency currency) {
    state = state.copyWith(currency: currency);
  }
}

final appPreferencesProvider =
    NotifierProvider<AppPreferencesNotifier, AppPreferences>(
      AppPreferencesNotifier.new,
    );
