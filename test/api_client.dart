import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:taskflow_api/core/api/api_exceptions.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<dynamic> get(String url) async {
    try {
      final response = await _client
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 15));
      return _processResponse(response);
    } on SocketException {
      throw NoInternetException();
    } on TimeoutException {
      throw ApiTimeoutException();
    } catch (e) {
      throw UnexpectedApiException(e.toString());
    }
  }

  dynamic _processResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return json.decode(response.body);
      case 400:
        throw BadRequestException(utf8.decode(response.bodyBytes));
      case 404:
        throw NotFoundException(
            'The requested resource was not found on the server.');
      case 500:
      case 501:
      case 502:
      case 503:
        throw ServerErrorException(
            'An internal server error occurred. Please try again later.');
      default:
        throw UnexpectedApiException(
            'Received an unexpected status code: ${response.statusCode}');
    }
  }
}