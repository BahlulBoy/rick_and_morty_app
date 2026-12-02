import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();

  ApiClient._internal();

  factory ApiClient() {
    return _instance;
  }

  final http.Client _client = http.Client();

  final String rickMortyBaseUrl = "https://rickandmortyapi.com/api";
  final String jsonPlaceholderUrl = "https://jsonplaceholder.typicode.com/posts";

  Future<http.Response> get(String path, {
    Map<String, String>? params,
  }) async {
    var uri = Uri.parse("$rickMortyBaseUrl$path");

    if (params?.isNotEmpty ?? false) {
      uri = uri.replace(queryParameters: params);
    }

    return _client.get(uri);
  }

  Future<http.Response> post(String path, {
    Map? body,
  }) async {
    var uri = Uri.parse("$jsonPlaceholderUrl$path");

    return _client.post(
      uri,
      body: (body != null) ? jsonEncode(body) : null,
      headers: {
        "content-type": "application/json; charset=UTF-8",
      },
    );
  }

  Future<http.Response> put(String path, {
    Map? body
  }) async {
    var uri = Uri.parse("$jsonPlaceholderUrl$path");

    return _client.put(
      uri,
      body: (body != null) ? jsonEncode(body) : null,
      headers: {
        "content-type": "application/json; charset=UTF-8",
      },
    );
  }

  Future<http.Response> delete(String path) async {
    var uri = Uri.parse("$jsonPlaceholderUrl$path");

    return _client.delete(
      uri,
      headers: {
        "content-type": "application/json; charset=UTF-8",
      },
    );
  }
}