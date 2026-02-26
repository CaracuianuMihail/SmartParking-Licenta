import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:aplicatie_android/core/config/api_config.dart';
import 'package:aplicatie_android/features/parking/data/dto/parking_status_dto.dart';

class ParkingRemoteDataSource {
  final http.Client _client;
  ParkingRemoteDataSource(this._client);

  static const _timeout = Duration(seconds: 8);

  Future<ParkingStatusDto> getTelemetry() async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/telemetry');

    try {
      debugPrint('TELEMETRY -> $uri');

      final res = await _client.get(uri).timeout(_timeout);

      debugPrint('TELEMETRY <- ${res.statusCode} ${res.body}');

      if (res.statusCode >= 400) {
        throw Exception('Eroare la /telemetry (${res.statusCode}).');
      }

      final json = jsonDecode(res.body) as Map<String, dynamic>;
      return ParkingStatusDto.fromJson(json);
    } on TimeoutException {
      throw Exception('Timeout: serverul nu răspunde.');
    } on SocketException {
      throw Exception('Nu pot conecta la server (rețea/IP).');
    }
  }
}