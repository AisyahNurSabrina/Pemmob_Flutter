
import 'package:flutter/material.dart';
import '../bloc/produk_bloc.dart';
import '../model/produk.dart';

class ProdukForm extends StatefulWidget {
  final Produk? produk;

  const ProdukForm({super.key, this.produk});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();

  final _kodeProdukTextboxController = TextEditingController();
  final _namaProdukTextboxController = TextEditingController();
  final _hargaProdukTextboxController = TextEditingController();

  bool _loading = false;

  String get judul =>
      widget.produk == null ? 'Tambah Produk' : 'Ubah Produk';

  @override
  void initState() {
    super.initState();

    if (widget.produk != null) {
      _kodeProdukTextboxController.text =
          widget.produk!.kodeProduk ?? '';
      _namaProdukTextboxController.text =
          widget.produk!.namaProduk ?? '';
      _hargaProdukTextboxController.text =
          widget.produk!.hargaProduk?.toString() ?? '';
    }
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      if (widget.produk == null) {
        await ProdukBloc.tambahProduk(
          kodeProduk: _kodeProdukTextboxController.text.trim(),
          namaProduk: _namaProdukTextboxController.text.trim(),
          harga: _hargaProdukTextboxController.text.trim(),
        );
      } else {
        await ProdukBloc.ubahProduk(
          id: widget.produk!.id!,
          kodeProduk: _kodeProdukTextboxController.text.trim(),
          namaProduk: _namaProdukTextboxController.text.trim(),
          harga: _hargaProdukTextboxController.text.trim(),
        );
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$judul berhasil')),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal: $e')),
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
        title: Text(judul),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _kodeProdukTextboxController,
                decoration: const InputDecoration(
                  labelText: 'Kode Produk',
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? 'Kode Produk harus diisi'
                        : null,
              ),
              TextFormField(
                controller: _namaProdukTextboxController,
                decoration: const InputDecoration(
                  labelText: 'Nama Produk',
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                        ? 'Nama Produk harus diisi'
                        : null,
              ),
              TextFormField(
                controller: _hargaProdukTextboxController,
                decoration: const InputDecoration(
                  labelText: 'Harga Produk',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Harga harus diisi';
                  }

                  final harga = int.tryParse(value);

                  if (harga == null || harga <= 0) {
                    return 'Harga harus berupa angka lebih dari 0';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loading ? null : _simpan,
                child: Text(
                  _loading ? 'Memproses...' : 'Simpan',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _kodeProdukTextboxController.dispose();
    _namaProdukTextboxController.dispose();
    _hargaProdukTextboxController.dispose();
    super.dispose();
  }
}
