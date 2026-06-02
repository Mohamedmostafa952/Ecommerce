import 'package:easy_localization/easy_localization.dart';
import 'package:ecommerce/ecommerce.dart';
import 'package:ecommerce/providers/lang_config.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale("en"), Locale("ar")],
      path: 'assets/translations',
      fallbackLocale: Locale("en"),
      child: ChangeNotifierProvider(
          create: (context) => LangConfig(),
          child: Ecommerce()),
    ),
  );
}
