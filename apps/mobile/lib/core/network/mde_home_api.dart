import 'dart:convert';
import 'dart:io';

class MdeHomeApi {
  MdeHomeApi({HttpClient? client}) : _client = client ?? HttpClient();

  static const String baseUrl = String.fromEnvironment(
    'MDE_API_BASE_URL',
    defaultValue: 'https://mde-api-production.up.railway.app/api/v1',
  );

  final HttpClient _client;

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('${baseUrl.replaceAll(RegExp(r'/+$'), '')}$path');
    final request = await _client.openUrl(method, uri).timeout(const Duration(seconds: 12));
    request.headers.set(HttpHeaders.acceptHeader, 'application/json');
    if (body != null) {
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(body));
    }
    final response = await request.close().timeout(const Duration(seconds: 12));
    final text = await response.transform(utf8.decoder).join();
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException('MDE API returned ${response.statusCode}: $text', uri: uri);
    }
    if (text.isEmpty) return <String, dynamic>{};
    final decoded = jsonDecode(text);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Unexpected MDE API response');
    }
    return decoded;
  }

  Future<List<Map<String, dynamic>>> getDevices() async {
    final response = await _request('GET', '/devices');
    final items = response['items'];
    if (items is! List) throw const FormatException('Device list is missing');
    return items.whereType<Map<String, dynamic>>().toList();
  }

  Future<void> setSwitch(String id, bool on) async {
    await _request('PATCH', '/devices/$id/commands', body: {
      'command': 'switch.set',
      'on': on,
    });
  }

  Future<void> setBrightness(String id, int brightness) async {
    await _request('PATCH', '/devices/$id/commands', body: {
      'command': 'dimmer.set',
      'brightness': brightness,
    });
  }

  void close() => _client.close(force: true);
}
