import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Utility class for network-related functions.
class NetworkUtil {
  /// Checks if the device currently has an active internet connection.
  static Future<bool> hasInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Converts DioException into a readable user-friendly message.
  static String getDioErrorMessage(DioException e) {
    String message = "Something went wrong";

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        message = "Request timed out. Please check your internet connection.";
        break;

      case DioExceptionType.badCertificate:
        message = "SSL Certificate error.";
        break;

      case DioExceptionType.badResponse:
        if (e.response != null && e.response?.statusCode != null) {
          if (kReleaseMode) {
            message =
                "Server is having some issues. Please try again later.";
          } else {
            message =
                "Server error: ${e.response?.statusCode} ${e.response?.statusMessage}";
          }
        } else {
          message = "Unexpected server response.";
        }
        break;

      case DioExceptionType.cancel:
        message = "Request cancelled.";
        break;

      case DioExceptionType.connectionError:
        message = "No internet connection detected.";
        break;

      case DioExceptionType.unknown:
        message = "Unexpected network error occurred.";
        break;
    }

    return message;
  }

  /// (Optional) Displays a no-internet dialog or toast.
  static void showNoInternetDialog({String message = 'Connection Error!!'}) {
    // TODO: Implement your UI alert logic here.
    // Example: showAlertToast(message: message, toastType: ToastType.FAILED);
  }
}
