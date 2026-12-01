
import 'dart:convert';

import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../model/registrasi.dart';

class RegistrasiBloc {
  static Future<Registrasi> registrasi({
    required String nama,
    required String email,
    required String password,
  }) async {
    final body = {
      'nama': nama,
      'email': email,
      'password': password,
    };

    final response = await Api().post(
      ApiUrl.registrasi,
      body,
    );

    final data = jsonDecode(response.body);

    return Registrasi.fromJson(data);
  }
}
