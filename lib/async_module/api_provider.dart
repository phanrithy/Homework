import 'package:flutter/material.dart';
import 'gridstyle_logic.dart';
import 'dark_logic.dart';
import 'package:provider/provider.dart';
import 'api_app.dart';

Widget apiProvider() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => GridStyleLogic()),
      ChangeNotifierProvider(create: (context) => DarkLogic()),
    ],
    child: ApiApp(),
  );
}