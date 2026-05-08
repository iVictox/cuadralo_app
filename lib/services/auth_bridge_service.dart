import 'dart:convert';

class AuthBridgeService {
  static const String _getTokenScript = '''
(function() {
  const token = localStorage.getItem('token');
  return token || '';
})();
''';

  static const String _watchScript = '''
(function() {
  if (window.__cbInjected) return;
  window.__cbInjected = true;
  var orig = localStorage.setItem.bind(localStorage);
  localStorage.setItem = function(key, value) {
    orig(key, value);
    if (key === 'token') {
      window.onAuthChanged.postMessage(value ? 'login' : 'logout');
    }
  };
  var origRm = localStorage.removeItem.bind(localStorage);
  localStorage.removeItem = function(key) {
    origRm(key);
    if (key === 'token') {
      window.onAuthChanged.postMessage('logout');
    }
  };
})();
''';

  String getTokenScript() => _getTokenScript;
  String getWatchScript() => _watchScript;

  String? extractUserIdFromToken(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final payload = utf8.decode(
        base64Url.decode(base64Url.normalize(parts[1])),
      );
      final data = jsonDecode(payload) as Map<String, dynamic>;
      return (data['id'] ?? data['sub'] ?? '').toString();
    } catch (_) {
      return null;
    }
  }
}
