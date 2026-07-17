import 'package:flutter/material.dart';
import 'package:smart_dsa_app/profile_screens/ThemeProvider.dart';
import 'package:smart_dsa_app/routes.dart';
import 'package:provider/provider.dart';

import 'navigation.dart';

void main() {
  runApp(
      ChangeNotifierProvider(
        create: (_) => ThemeProvider(),
        child: MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.themeMode,
      home: const navigation(),
      routes: AllRoutes.routes,
    );
  }
}
