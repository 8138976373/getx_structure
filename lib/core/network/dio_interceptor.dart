import 'dart:convert';
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.addAll({
      "Content-Type": "application/json",
      "Accept": "application/json",
      // "Authorization": "Bearer ${token ?? ''}",
    });

    if (!kReleaseMode) {
      log("${options.method} ${options.uri}", name: "Dio Request");
      if (options.data != null) {
        log(jsonEncode(options.data), name: "Request Data");
      }
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (!kReleaseMode) {
      log("${response.statusCode}", name: "Response Code");
      log(jsonEncode(response.data), name: "Response Data");
    }
    super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    if (!kReleaseMode) {
      log("${err.type} - ${err.message}", name: "Dio Error");
    }

    if (err.response?.statusCode == 401) {
      // TODO: Add refresh token or redirect to login
    }

    super.onError(err, handler);
  }
}
