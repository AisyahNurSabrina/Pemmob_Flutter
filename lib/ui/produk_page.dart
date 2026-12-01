
import 'package:flutter/material.dart';
import '../bloc/produk_bloc.dart';
import '../model/produk.dart';
import 'produk_detail.dart';
import 'produk_form.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  late Future<List<Produk>> _produkFuture;

  @override
  void initState() {
    super.initState();
    _loadProduk();
  }

  void _loadProduk() {
    _produkFuture = ProdukBloc.getProduk();
  }

  Future<void> _refreshProduk() async {
    setState(() {
      _loadProduk();
    });

    await _produkFuture;
  }

  Future<void> _tambahProduk() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProdukForm(),
      ),
    );

    if (result == true && mounted) {
      setState(_loadProduk);
    }
  }

  Future<void> _detailProduk(Produk produk) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProdukDetail(
          produk: produk,
        ),
      ),
    );

    if (result == true && mounted) {
      setState(_loadProduk);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Produk'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _tambahProduk,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: const Text('Logout'),
              trailing: const Icon(Icons.logout),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: FutureBuilder<List<Produk>>(
        future: _produkFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Gagal memuat produk: ${snapshot.error}'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(_loadProduk);
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }

          final produk = snapshot.data ?? [];

          if (produk.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshProduk,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 300),
                  Center(child: Text('Belum ada produk')),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshProduk,
            child: ListView.builder(
              itemCount: produk.length,
              itemBuilder: (context, index) {
                return ItemProduk(
                  produk: produk[index],
                  onTap: () => _detailProduk(produk[index]),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class ItemProduk extends StatelessWidget {
  final Produk produk;
  final VoidCallback onTap;

  const ItemProduk({
    super.key,
    required this.produk,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: ListTile(
          title: Text(produk.namaProduk ?? '-'),
          subtitle: Text(
            'Rp ${produk.hargaProduk ?? 0}',
          ),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
