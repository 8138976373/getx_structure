import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/endpoints.dart';
import 'custom_dio_exception.dart';
import 'dio_interceptor.dart';
import 'network_utils.dart';

enum Method { get, post, put, delete }

class DioService {
  final Dio dio;

  DioService() : dio = Dio(BaseOptions(baseUrl: EndPoints.baseUrl)) {
    dio.interceptors.add(DioInterceptor());
  }

  Future<Response?> request(
    String endpoint, {
    required Method method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? requestParam,
    dynamic formData,
  }) async {
    try {
      // ✅ Check Internet before sending any request
      final hasInternet = await NetworkUtil.hasInternetConnection();
      if (!hasInternet) {
        NetworkUtil.showNoInternetDialog();
        throw CustomDioException(message: "No internet connection detected.");
      }

      // ✅ Log request info in debug mode
      if (!kReleaseMode) {
        log("${dio.options.baseUrl}$endpoint", name: "Request URL");
        if (body != null) log(json.encode(body), name: "Request Body");
      }

      Response response;

      // ✅ Handle HTTP methods
      switch (method) {
        case Method.post:
          response = await dio.post(endpoint, data: formData ?? body);
          break;
        case Method.get:
          response = await dio.get(endpoint, queryParameters: requestParam);
          break;
        case Method.put:
          response = await dio.put(endpoint, data: formData ?? body);
          break;
        case Method.delete:
          response = await dio.delete(endpoint, data: formData ?? body);
          break;
      }

      // ✅ Log response in debug mode
      if (!kReleaseMode) {
        log("${response.statusCode}", name: "Response Code");
        log(json.encode(response.data), name: "Response Data");
      }

      return response;
    } on DioException catch (e) {
      final errorMsg = e.response?.data?['message'] ?? NetworkUtil.getDioErrorMessage(e);
      throw CustomDioException(
        message: errorMsg,
        statusCode: e.response?.statusCode,
      );
    } catch (e, s) {
      log(e.toString(), stackTrace: s, name: "DioService Error");
      throw CustomDioException(message: "Unexpected error occurred");
    }
  }
}
