import 'dart:convert';

import 'package:abia/core/network/api_config.dart';
import 'package:http/http.dart' as http;

/// Erreur renvoyée par l'API ou par le réseau.
class ApiException implements Exception {
  const ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => statusCode == null
      ? 'ApiException: $message'
      : 'ApiException ($statusCode): $message';
}

/// Client HTTP minimal qui ajoute le token Bearer et décode le JSON.
class ApiClient {
  ApiClient({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        baseUrl = baseUrl ?? ApiConfig.baseUrl;

  final http.Client _client;
  final String baseUrl;

  String? _token;

  void setToken(String? token) => _token = token;

  Future<dynamic> getJson(
    String path, {
    Map<String, String>? queryParameters,
  }) async {
    final uri = Uri.parse('$baseUrl$path').replace(
      queryParameters: queryParameters?.isEmpty ?? true ? null : queryParameters,
    );

    return _send(() => _client.get(uri, headers: _headers()));
  }

  Future<dynamic> postJson(String path, Object body) async {
    final uri = Uri.parse('$baseUrl$path');

    return _send(
      () => _client.post(
        uri,
        headers: _headers(includeContentType: true),
        body: jsonEncode(body),
      ),
    );
  }

  Map<String, String> _headers({bool includeContentType = false}) {
    final headers = <String, String>{
      'Accept': 'application/json',
      if (includeContentType) 'Content-Type': 'application/json',
    };

    final token = _token;
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  Future<dynamic> _send(Future<http.Response> Function() request) async {
    try {
      final response = await request();
      final decoded = response.body.isEmpty
          ? null
          : jsonDecode(utf8.decode(response.bodyBytes));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        final message = decoded is Map && decoded['message'] is String
            ? decoded['message'] as String
            : 'Erreur réseau (${response.statusCode}).';
        throw ApiException(message, statusCode: response.statusCode);
      }

      return decoded;
    } on ApiException {
      rethrow;
    } on FormatException {
      throw const ApiException('Réponse serveur invalide.');
    } on Exception catch (error) {
      throw ApiException('Impossible de joindre le serveur : $error');
    }
  }

  void dispose() => _client.close();
}
