import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class Api {
  Future<Response> postRequest({
    required String baseUrl,
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? data,
    Map<String, dynamic>? headers,
  }) async {
    Dio dio = Dio(
      BaseOptions(
        //baseUrl: baseUrl,
        validateStatus: (status) => true,
      ),
    );
    dio.interceptors.add(PrettyDioLogger());

    Response response = await dio.post(
      baseUrl + path,
      queryParameters: queryParameters,
      data: data, // Body form-data
      options: Options(
        headers: headers,
      ),
    );
    return response;
  }

  Future<Response> getRequest({
    required String baseUrl,
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    Dio dio = Dio(
      BaseOptions(
        //baseUrl: baseUrl,
        validateStatus: (status) => true,
      ),
    );
    dio.interceptors.add(PrettyDioLogger());

    Response response = await dio.get(
      baseUrl + path,
      queryParameters: queryParameters,
      options: Options(
        headers: headers,
      ),
    );
    return response;
  }

  Future<Response> postRequestAdvanced(
      String baseUrl,
      String path,
      Map<String, dynamic> queryParameters,
      ) async {
    Response response = await Dio(
      BaseOptions(
        baseUrl: baseUrl,
      ),
    ).post(
      path,
      queryParameters: queryParameters,
    );
    return response;
  }
}

/*
// Adding interceptors
    dio.interceptors.addAll([
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Example: Add authorization token if needed
          options.headers.addAll({
            "Authorization": "Bearer your_token_here",
            "Content-Type": "application/json",
          });
          print("Request: ${options.method} ${options.path}");
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // Log response or handle global success logic
          print("Response: ${response.statusCode}");
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          // Handle global errors (e.g., logging, retries)
          print("Error: ${e.message}");
          return handler.next(e);
        },
      ),
    ]);
 */

/*
get old

  Future<Response> getRequest({
    required String baseUrl,
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {





    Response response = await Dio(
      BaseOptions(baseUrl: baseUrl, validateStatus: (status) => true),
    ).get(path, queryParameters: queryParameters,
      options: Options(
        headers: headers,
      ),
    );
    return response;
  }
 */