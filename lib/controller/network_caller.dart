import 'dart:convert';

import 'package:http/http.dart'as http;
import 'package:weather_app/controller/network_response.dart';

class NetworkCaller {
  Future<NetworkResponse> postRequest(
    String url,
    Map<String, dynamic>? body,
  ) async {
    try {
      final response = await http.post(Uri.parse(url), body: jsonEncode(body));

      if (response.statusCode == 200) {
        return NetworkResponse(
          isSuccess: true,
          statusCode: 200,
          jsonResponse: jsonDecode(response.body)
        );
      } else {
        return NetworkResponse(
          isSuccess: false,
          statusCode: 400,
          jsonResponse: jsonDecode(response.body),
        );
      }
    } catch (e) {
      throw (e.toString());
    }
  }


 Future<NetworkResponse> getRequest(String url) async {
    try {
      final response = await http.get(
        Uri.parse(url),
        // headers: {
        //   'Accept':'*/*',
      
        // },
      );
      
      if (response.statusCode == 200) {
        print(response.body.runtimeType);
        return NetworkResponse(
          isSuccess: true,
          statusCode: 200,
          jsonResponse:jsonDecode(response.body.toString()) as Map<String,dynamic>,
        );
      } else {
        print('API Error: ${response.statusCode} - ${response.body}');
        return NetworkResponse(
          isSuccess: false,
          statusCode: response.statusCode,
          jsonResponse: {'error': 'Failed to load data'},
        );
      }
    } catch (e) {
      print('GET Error: $e');
      return NetworkResponse(
        isSuccess: false,
        statusCode: 500,
        jsonResponse: {'error': e.toString()},
      );
    }
  }
}
