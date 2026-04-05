import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/product_provider.dart';

class ProductListPage extends ConsumerWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(productProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Manajemen Produk')),
      body: productState.when(
        data: (products) {
          if (products.isEmpty) return const Center(child: Text('Belum ada produk'));
          return RefreshIndicator(
            onRefresh: () => ref.read(productProvider.notifier).refresh(),
            child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text('Stok: ${product.stock}'),
                  trailing: Text('Rp ${product.price}'),
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text(error.toString())),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigasi ke form tambah produk
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}