import 'package:dio/dio.dart';
import 'package:stockly_101/core/error/failure.dart';

Failure mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
      return const NetworkFailure();

    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.transformTimeout:
      return const TimeoutFailure();

    case DioExceptionType.badResponse:
      return _mapBadResponser(e.response);

    case DioExceptionType.cancel:
      return const UnknownFailure('The request was cancelled.');

    case DioExceptionType.badCertificate:
      return const UnknownFailure('Security certificate validation failed.');

    case DioExceptionType.unknown:
      return const UnknownFailure();
  }
}

Failure _mapBadResponser(Response<dynamic>? response) {
  final statusCode = response?.statusCode;
  final serverMessage = _extractMessage(response?.data);

  if (statusCode == 401) {
    return const UnauthorizedFailure();
  }
  if (statusCode == 404) {
    return NotFoundFailure(serverMessage);
  }
  if (statusCode != null && statusCode >= 500) {
    return ServerFailure(null, statusCode);
  }
  return ServerFailure(
    serverMessage ??
        'Something went wrong with your request. Please check and try again.',
    statusCode,
  );
}

String? _extractMessage(Object? data) {
  if (data is Map<String, dynamic>) {
    final message = data['message'];
    if (message is String && message.trim().isNotEmpty) {
      return message;
    }
  }
  return null;
}
