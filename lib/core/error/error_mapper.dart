import 'package:dio/dio.dart';
import 'package:stockly_101/core/error/failure.dart';

Failure mapDioException(DioException e) {
  final Response<dynamic>? response = e.response;

  switch (e.type) {
    case DioExceptionType.connectionError:
      return const NetworkFailure();

    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutFailure();

    case DioExceptionType.cancel:
      return const UnknownFailure('The request was intentionally cancelled.');

    case DioExceptionType.badResponse:
      return _errorHelper(response);

    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return const UnknownFailure();
  }
}

Failure _errorHelper(Response<dynamic>? response) {
  final int? statusCode = response?.statusCode;
  final data = response?.data;

  if (statusCode == 401) {
    return UnauthorizedFailure(_extractMessage(data));
  }
  if (statusCode == 404) {
    return NotFoundFailure(_extractMessage(data));
  }
  if (statusCode != null && statusCode >= 500 && statusCode <= 599) {
    return const ServerFailure();
  }
  return const UnknownFailure();
}

String? _extractMessage(dynamic data) {
  if (data is Map<String, dynamic>) {
    return data['message'].toString();
  }
  return null;
}
