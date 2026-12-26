import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:library_project/core/network/dio_client.dart';

class _FakeAdapter implements HttpClientAdapter {
  Object data;

  _FakeAdapter({this.data = const <String, dynamic>{}});

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      jsonEncode(data),
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('DioClient', () {
    test('configures base URL, timeouts, and JSON headers', () {
      const timeout = Duration(seconds: 15);
      final client = DioClient(
        baseUrl: 'https://example.test/api',
        timeout: timeout,
      );

      expect(client.dio.options.baseUrl, 'https://example.test/api');
      expect(client.dio.options.connectTimeout, timeout);
      expect(client.dio.options.sendTimeout, timeout);
      expect(client.dio.options.receiveTimeout, timeout);
      expect(client.dio.options.headers['Accept'], 'application/json');
      expect(client.dio.options.headers['Content-Type'], 'application/json');
      expect(client.dio.options.responseType, ResponseType.json);
    });

    test('handles a successful HTTP response', () async {
      final dio = Dio();
      dio.httpClientAdapter = _FakeAdapter(
        data: <String, dynamic>{'status': 'ok'},
      );
      final client = DioClient(dio: dio);

      final response = await client.dio.get('/test');

      expect(response.statusCode, 200);
      expect(response.data['status'], 'ok');
    });

    test('can prepare and clear a default header', () {
      final client = DioClient();

      client.setDefaultHeader('Authorization', 'Bearer future-token');
      expect(
        client.dio.options.headers['Authorization'],
        'Bearer future-token',
      );

      client.clearDefaultHeader('Authorization');
      expect(client.dio.options.headers.containsKey('Authorization'), false);
    });
  });
}
