import 'package:dio/dio.dart';

import '../storage/secure_storage.dart';
import 'end_point.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: EndPoints.baseUrl,
        responseType: ResponseType.plain,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {

          final token = await SecureStorage.getToken();

          print("=================================");
          print("REQUEST => ${options.method}");
          print("URL => ${options.baseUrl}${options.path}");
          print("TOKEN => $token");

          if (token != null && token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }

          print("HEADERS => ${options.headers}");

          if (options.queryParameters.isNotEmpty) {
            print("QUERY => ${options.queryParameters}");
          }

          if (options.data != null) {
            print("BODY => ${options.data}");
          }

          print("=================================");

          handler.next(options);
        },

        onResponse: (response, handler) {
          print("=================================");
          print("STATUS => ${response.statusCode}");
          print("RESPONSE => ${response.data}");
          print("=================================");

          handler.next(response);
        },

        onError: (DioException e, handler) {
          print("=================================");
          print("ERROR => ${e.message}");
          print("STATUS => ${e.response?.statusCode}");
          print("DATA => ${e.response?.data}");
          print("=================================");

          handler.next(e);
        },
      ),
    );
  }
}