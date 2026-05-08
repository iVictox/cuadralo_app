import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/webview_screen.dart';

class CuadraloApp extends StatelessWidget {
  const CuadraloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cuadralo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const WebViewScreen(),
    );
  }
}
