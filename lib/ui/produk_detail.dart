
import 'package:flutter/material.dart';
import 'produk_form.dart';
import '../model/produk.dart';

class ProdukDetail extends StatefulWidget {
  final Produk? produk;

  const ProdukDetail({super.key, this.produk});

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Kode Produk : ${widget.produk?.kodeProduk ?? '-'}",
              style: const TextStyle(fontSize: 20),
            ),
            Text(
              "Nama Produk : ${widget.produk?.namaProduk ?? '-'}",
              style: const TextStyle(fontSize: 20),
            ),
            Text(
              "Harga Produk : ${widget.produk?.hargaProduk ?? '-'}",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            _tombolUbahHapus(),
          ],
        ),
      ),
    );
  }

  Widget _tombolUbahHapus() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          child: const Text("UBAH"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProdukForm(
                  produk: widget.produk,
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 10),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
          ),
          child: const Text("HAPUS"),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text("Konfirmasi"),
                  content: const Text(
                    "Yakin ingin menghapus produk ini?",
                  ),
                  actions: [
                    TextButton(
                      child: const Text("Batal"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    TextButton(
                      child: const Text("Hapus"),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                );
              },
            );
          },
        ),
      ],
    );
  }
}
