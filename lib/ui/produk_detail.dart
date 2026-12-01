
import 'package:flutter/material.dart';
import '../bloc/produk_bloc.dart';
import '../model/produk.dart';
import 'produk_form.dart';

class ProdukDetail extends StatefulWidget {
  final Produk? produk;

  const ProdukDetail({super.key, this.produk});

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  bool _loading = false;

  Future<void> _ubahProduk() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProdukForm(
          produk: widget.produk,
        ),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  Future<void> _hapusProduk() async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Konfirmasi'),
          content: const Text(
            'Yakin ingin menghapus produk ini?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (konfirmasi != true) return;

    setState(() => _loading = true);

    try {
      await ProdukBloc.hapusProduk(widget.produk!.id!);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Produk berhasil dihapus'),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menghapus produk: $e')),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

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
              'Kode Produk: ${widget.produk?.kodeProduk ?? '-'}',
              style: const TextStyle(fontSize: 20),
            ),
            Text(
              'Nama Produk: ${widget.produk?.namaProduk ?? '-'}',
              style: const TextStyle(fontSize: 20),
            ),
            Text(
              'Harga Produk: ${widget.produk?.hargaProduk ?? '-'}',
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            if (_loading)
              const CircularProgressIndicator()
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _ubahProduk,
                    child: const Text('UBAH'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: _hapusProduk,
                    child: const Text('HAPUS'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
