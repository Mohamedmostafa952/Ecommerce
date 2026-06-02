import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LangConfig extends ChangeNotifier {
  //int langValue = 1
  // when closing the app and opening it again the lang will be started with 1
  // correct get value from stored lang code on easy localization package
  // needs function to get context

  int getLangValue(BuildContext context) {
    return context.locale.languageCode == 'ar' ? 2 : 1;
  }

  void changeLang(BuildContext context, int value) async {
    if (value == 1) {
      await context.setLocale(Locale("en"));
      notifyListeners();
    } else if (value == 2) {
      await context.setLocale(Locale("ar"));
      notifyListeners();
    }
  }
}
