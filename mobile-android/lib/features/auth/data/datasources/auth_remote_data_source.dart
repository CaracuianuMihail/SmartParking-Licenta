import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:aplicatie_android/core/config/api_config.dart';
import 'package:aplicatie_android/features/auth/data/dto/auth_dto.dart';

class AuthRemoteDataSource {
  final http.Client _client;
  AuthRemoteDataSource(this._client);

  static const _timeout = Duration(seconds: 10);

  Map<String, dynamic> _safeJsonDecode(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      return {'message': decoded.toString()};
    } catch (_) {
      return {'message': body.isEmpty ? 'Răspuns gol de la server.' : body};
    }
  }

  Future<BasicResponseDto> register({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/auth/register');

    try {
      debugPrint('REGISTER -> $uri');

      final res = await _client
          .post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'confirm_password': confirmPassword,
        }),
      )
          .timeout(_timeout);

      debugPrint('REGISTER <- ${res.statusCode} ${res.body}');

      final json = _safeJsonDecode(res.body);

      if (res.statusCode >= 400) {
        return BasicResponseDto(
          ok: false,
          message: json['message']?.toString() ?? 'Eroare la înregistrare.',
        );
      }

      return BasicResponseDto.fromJson(json);
    } on TimeoutException {
      return BasicResponseDto(ok: false, message: 'Timeout: serverul nu răspunde.');
    } on SocketException {
      return BasicResponseDto(ok: false, message: 'Nu pot conecta la server (rețea/IP).');
    } catch (e) {
      return BasicResponseDto(ok: false, message: 'Eroare: $e');
    }
  }

  Future<LoginResponseDto> login({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/auth/login');

    try {
      debugPrint('LOGIN -> $uri');

      final res = await _client
          .post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      )
          .timeout(_timeout);

      debugPrint('LOGIN <- ${res.statusCode} ${res.body}');

      final json = _safeJsonDecode(res.body);

      if (res.statusCode >= 400) {
        return LoginResponseDto(
          ok: false,
          message: json['message']?.toString() ?? 'Eroare la logare.',
        );
      }

      return LoginResponseDto.fromJson(json);
    } on TimeoutException {
      return LoginResponseDto(ok: false, message: 'Timeout: serverul nu răspunde.');
    } on SocketException {
      return LoginResponseDto(ok: false, message: 'Nu pot conecta la server (rețea/IP).');
    } catch (e) {
      return LoginResponseDto(ok: false, message: 'Eroare: $e');
    }
  }
}