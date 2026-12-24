import 'package:flutter_test/flutter_test.dart';
import 'package:mde_home/core/integrations/home_assistant_client.dart';

void main() {
  group('HomeAssistantClient URL validation', () {
    test('normalizes a valid local hub URL', () {
      final uri = HomeAssistantClient.normalizeBaseUrl(' http://homeassistant.local:8123/ ');
      expect(uri.toString(), 'http://homeassistant.local:8123');
    });

    test('accepts HTTPS URLs', () {
      final uri = HomeAssistantClient.normalizeBaseUrl('https://ha.example.com');
      expect(uri.scheme, 'https');
    });

    test('rejects non HTTP schemes', () {
      expect(
        () => HomeAssistantClient.normalizeBaseUrl('file:///etc/passwd'),
        throwsFormatException,
      );
    });

    test('rejects URLs containing credentials or query strings', () {
      expect(
        () => HomeAssistantClient.normalizeBaseUrl('http://user:pass@ha.local:8123'),
        throwsFormatException,
      );
      expect(
        () => HomeAssistantClient.normalizeBaseUrl('http://ha.local:8123?token=secret'),
        throwsFormatException,
      );
    });
  });
}
