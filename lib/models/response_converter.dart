import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:get/get_connect/http/src/response/response.dart';

class ResponseConverter {
  static Response convertHttpToGetxResponse(http.Response httpResponse) {
    Map<String, String> headers = {};

    httpResponse.headers.forEach((key, values) {
      headers[key] = _concatenateHeaderValues(values);
    });

    return Response(
      body: jsonDecode(httpResponse.body),
      statusCode: httpResponse.statusCode,
      statusText: httpResponse.reasonPhrase,
      headers: headers,
    );
  }

  static String _concatenateHeaderValues(dynamic values) {
    if (values is Iterable<String>) {
      return values.join(', ');
    } else {
      return '';
    }
  }
}
