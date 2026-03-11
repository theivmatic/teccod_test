import 'dart:async';
import 'package:dio/dio.dart';
import 'package:teccod_test/core/network/api_exception.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({
    required String baseUrl,
    Duration timeout = const Duration(seconds: 10),
  }) : _dio = Dio(
         BaseOptions(
           baseUrl: baseUrl,
           connectTimeout: timeout,
           receiveTimeout: timeout,
         ),
       );

  Future<Response> post(
    String path, {
    Map<String, dynamic>? data,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(path, data: data, options: options);

      if (response.statusCode == 200) {
        return response;
      }

      throw ApiException(
        'Unexpected response',
        statusCode: response.statusCode,
      );
    } on DioException catch (e) {
      throw _mapError(e);
    } on TimeoutException {
      throw ApiException('Request timeout');
    }
  }

  ApiException _mapError(DioException e) {
    if (e.type == .connectionTimeout || e.type == .receiveTimeout) {
      return ApiException('Server timeout');
    }

    if (e.type == .connectionError) {
      return ApiException('No internet connection');
    }

    if (e.response != null) {
      final data = e.response!.data;

      if (data is Map && data['message'] != null) {
        return ApiException(
          data['message'],
          statusCode: e.response!.statusCode,
        );
      }

      return ApiException('Server error', statusCode: e.response!.statusCode);
    }

    return ApiException('Network error');
  }
}
