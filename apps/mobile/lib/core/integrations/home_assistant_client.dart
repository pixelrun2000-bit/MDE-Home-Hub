import 'dart:convert';
import 'dart:io';

class HomeAssistantClient {
  HomeAssistantClient({HttpClient? client}) : _client = client ?? HttpClient();

  final HttpClient _client;

  static Uri normalizeBaseUrl(String input) {
    final value = input.trim().replaceAll(RegExp(r'/+$'), '');
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme || uri.host.isEmpty ||
        (uri.scheme != 'http' && uri.scheme != 'https') ||
        uri.userInfo.isNotEmpty || uri.hasQuery || uri.hasFragment) {
      throw const FormatException('Enter a valid http:// or https:// Home Assistant URL.');
    }
    return uri;
  }

  Future<Map<String, dynamic>> _get(Uri uri, String token) async {
    final request = await _client.getUrl(uri).timeout(const Duration(seconds: 10));
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/json')
      ..set(HttpHeaders.authorizationHeader, 'Bearer $token');
    final response = await request.close().timeout(const Duration(seconds: 10));
    final body = await response.transform(utf8.decoder).join();
    if (response.statusCode == 401 || response.statusCode == 403) {
      throw const HttpException('Home Assistant rejected this token. Check the token and try again.');
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException('Home Assistant returned HTTP ${response.statusCode}.');
    }
    final decoded = jsonDecode(body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected Home Assistant response.');
    }
    return decoded;
  }

  Future<void> verify(String baseUrl, String token) async {
    if (token.trim().isEmpty) throw const FormatException('A long-lived access token is required.');
    final base = normalizeBaseUrl(baseUrl);
    final response = await _get(base.resolve('/api/'), token.trim());
    if (response['message'] != 'API running.') {
      throw const FormatException('The URL responded, but it does not look like the Home Assistant API.');
    }
  }

  Future<List<Map<String, dynamic>>> getStates(String baseUrl, String token) async {
    final base = normalizeBaseUrl(baseUrl);
    final request = await _client.getUrl(base.resolve('/api/states')).timeout(const Duration(seconds: 10));
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/json')
      ..set(HttpHeaders.authorizationHeader, 'Bearer ${token.trim()}');
    final response = await request.close().timeout(const Duration(seconds: 10));
    final body = await response.transform(utf8.decoder).join();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException('Unable to read Home Assistant states (HTTP ${response.statusCode}).');
    }
    final decoded = jsonDecode(body);
    if (decoded is! List) throw const FormatException('Invalid states response.');
    return decoded.whereType<Map<String, dynamic>>().toList();
  }

  Future<void> callService({
    required String baseUrl,
    required String token,
    required String domain,
    required String service,
    required Map<String, dynamic> data,
  }) async {
    if (!RegExp(r'^[a-z_]+$').hasMatch(domain) || !RegExp(r'^[a-z_]+$').hasMatch(service)) {
      throw const FormatException('Invalid Home Assistant service.');
    }
    final base = normalizeBaseUrl(baseUrl);
    final uri = base.resolve('/api/services/$domain/$service');
    final request = await _client.postUrl(uri).timeout(const Duration(seconds: 10));
    request.headers
      ..set(HttpHeaders.acceptHeader, 'application/json')
      ..set(HttpHeaders.contentTypeHeader, 'application/json')
      ..set(HttpHeaders.authorizationHeader, 'Bearer ${token.trim()}');
    request.write(jsonEncode(data));
    final response = await request.close().timeout(const Duration(seconds: 10));
    await response.drain<void>();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException('Home Assistant command failed (HTTP ${response.statusCode}).');
    }
  }

  void close() => _client.close(force: true);
}
