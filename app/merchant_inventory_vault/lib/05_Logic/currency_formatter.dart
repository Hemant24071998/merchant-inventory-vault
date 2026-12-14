import 'package:intl/intl.dart';
import 'package:merchant_inventory_vault/02_viewmodel/settings/app_preference_provider.dart';

class CurrencyFormatter {
  static String symbol(AppCurrency currency) {
    switch (currency) {
      case AppCurrency.inr:
        return '₹';
      case AppCurrency.pln:
        return 'zł';
      case AppCurrency.usd:
        return r'$';
    }
  }

  static String format(num amount, AppCurrency currency) {
    switch (currency) {
      case AppCurrency.inr:
        return NumberFormat.currency(
          locale: 'en_IN',
          symbol: '₹',
          decimalDigits: 2,
        ).format(amount);

      case AppCurrency.pln:
        return NumberFormat.currency(
          locale: 'pl_PL',
          symbol: 'zł',
          decimalDigits: 2,
        ).format(amount);

      case AppCurrency.usd:
        return NumberFormat.currency(
          locale: 'en_US',
          symbol: r'$',
          decimalDigits: 2,
        ).format(amount);
    }
  }
}
