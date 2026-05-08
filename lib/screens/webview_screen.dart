import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../widgets/webview_controller.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  final AppWebController _ctrl = AppWebController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _ctrl.canGoBack()) {
          _ctrl.goBack();
        }
      },
      child: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        resizeToAvoidBottomInset: false,
        body: _ctrl.webView,
      ),
    );
  }
}
