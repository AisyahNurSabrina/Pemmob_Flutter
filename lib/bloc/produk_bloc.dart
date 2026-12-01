
import 'dart:convert';

import '../helpers/api.dart';
import '../helpers/api_url.dart';
import '../model/produk.dart';

class ProdukBloc {
  // READ: Mengambil semua produk
  static Future<List<Produk>> getProduk() async {
    final response = await Api().get(ApiUrl.listProduk);

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['status'] == true) {
      final List hasil = data['data'];

      return hasil
          .map((item) => Produk.fromJson(
                Map<String, dynamic>.from(item),
              ))
          .toList();
    }

    throw Exception('Gagal mengambil produk');
  }

  // CREATE: Menambahkan produk
  static Future<String> tambahProduk({
    required String kodeProduk,
    required String namaProduk,
    required String harga,
  }) async {
    final response = await Api().post(
      ApiUrl.createProduk,
      {
        'kode_produk': kodeProduk,
        'nama_produk': namaProduk,
        'harga': harga,
      },
    );

    final data = jsonDecode(response.body);

    if ((response.statusCode == 200 ||
            response.statusCode == 201) &&
        data['status'] == true) {
      return 'Produk berhasil ditambahkan';
    }

    throw Exception('Gagal menambahkan produk: ${response.body}');
  }

  // UPDATE: Mengubah produk
  static Future<String> ubahProduk({
    required int id,
    required String kodeProduk,
    required String namaProduk,
    required String harga,
  }) async {
    final response = await Api().put(
      ApiUrl.updateProduk(id),
      {
        'kode_produk': kodeProduk,
        'nama_produk': namaProduk,
        'harga': harga,
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 &&
        data['status'] == true) {
      return 'Produk berhasil diubah';
    }

    throw Exception('Gagal mengubah produk: ${response.body}');
  }

  // DELETE: Menghapus produk
  static Future<String> hapusProduk(int id) async {
    final response = await Api().delete(
      ApiUrl.deleteProduk(id),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 &&
        data['status'] == true) {
      return 'Produk berhasil dihapus';
    }

    throw Exception('Gagal menghapus produk: ${response.body}');
  }
}
