
import 'dart:convert';

import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../model/login.dart';

class LoginBloc {
  static Future<Login> login({
    required String email,
    required String password,
  }) async {
    final body = {
      'email': email,
      'password': password,
    };

    final response = await Api().post(
      ApiUrl.login,
      body,
    );

    final data = jsonDecode(response.body);

    return Login.fromJson(data);
  }
}