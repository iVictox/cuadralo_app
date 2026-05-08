import 'package:webview_flutter/webview_flutter.dart';
import '../core/constants.dart';
import '../services/auth_bridge_service.dart';

class AppWebController {
  final AuthBridgeService _authBridge = AuthBridgeService();
  late final WebViewController _ctrl;
  late final WebViewWidget _webView;

  WebViewWidget get webView => _webView;

  AppWebController() {
    _ctrl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse('${AppConstants.baseUrl}/login'))
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (request) =>
              _decideNavigation(request.url),
          onPageStarted: (url) {
            _ctrl.runJavaScript(_authBridge.getWatchScript());
          },
          onPageFinished: (url) async {
            await _ctrl.runJavaScript(_datePickerCss);
            await _fetchToken();
          },
        ),
      )
      ..addJavaScriptChannel(
        'onAuthChanged',
        onMessageReceived: (message) {
          if (message.message == 'login') _fetchToken();
        },
      );

    _webView = WebViewWidget(controller: _ctrl);
  }

  NavigationDecision _decideNavigation(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return NavigationDecision.prevent;

    final ownHost = _ownHost;
    final apiHost = _apiHost;

    if (uri.host == ownHost || uri.host == apiHost) {
      return NavigationDecision.navigate;
    }

    if (_oauthHosts.any((h) => uri.host == h || uri.host.endsWith('.$h'))) {
      return NavigationDecision.navigate;
    }

    if (uri.scheme == 'cuadralo') return NavigationDecision.navigate;

    return NavigationDecision.navigate;
  }

  Future<void> _fetchToken() async {
    try {
      final result = await _ctrl.runJavaScriptReturningResult(
        _authBridge.getTokenScript(),
      );
      final token = result.toString();
      if (token.isNotEmpty && token != 'null') {
        _authBridge.extractUserIdFromToken(token);
      }
    } catch (_) {}
  }

  Future<bool> canGoBack() async => _ctrl.canGoBack();
  Future<void> goBack() async => _ctrl.goBack();
  Future<void> reload() async => _ctrl.reload();
  Future<void> loadUrl(String url) async =>
      _ctrl.loadRequest(Uri.parse(url));

  void dispose() {}
}

const String _ownHost = 'cuadralo.club';
const String _apiHost = 'api.cuadralo.club';

const Set<String> _oauthHosts = {
  'accounts.google.com', 'googleapis.com', 'google.com', 'gstatic.com',
  'facebook.com', 'www.facebook.com', 'm.facebook.com', 'graph.facebook.com',
  'appleid.apple.com',
};

const String _datePickerCss = '''
(function() {
  if (document.getElementById('__cuadraloCss')) return;
  var s = document.createElement('style');
  s.id = '__cuadraloCss';
  s.textContent = `
input[type="date"],
input[type="datetime-local"],
input[type="time"] {
  appearance: none !important;
  -webkit-appearance: none !important;
  background-color: #2A1A3A !important;
  color: #FFFFFF !important;
  border: 1px solid #E91E63 !important;
  border-radius: 8px !important;
  padding: 12px 16px !important;
  font-size: 15px !important;
  outline: none !important;
  width: 100% !important;
  box-sizing: border-box !important;
}
input[type="date"]:focus,
input[type="datetime-local"]:focus,
input[type="time"]:focus {
  border-color: #FF4081 !important;
  box-shadow: 0 0 0 2px rgba(233,30,99,0.3) !important;
}
input[type="date"]::-webkit-calendar-picker-indicator {
  filter: invert(0.8) !important;
  cursor: pointer !important;
  padding: 4px !important;
}
`;
  document.head.appendChild(s);
})();
''';
