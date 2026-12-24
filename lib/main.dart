import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: ProductsPage(),
      ),
    ));

class Product {
  final String name;
  final int price;
  const Product(this.name, this.price);
}

const products = [
  Product('رز 5 كغم', 9000),
  Product('زيت 1 لتر', 2500),
  Product('سكر 1 كغم', 1250),
  Product('شاي 450 غم', 4000),
];

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});
  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final Map<Product, int> cart = {};
  String query = '';

  int get total =>
      cart.entries.fold(0, (s, e) => s + e.key.price * e.value);

  @override
  Widget build(BuildContext context) {
    final list =
        products.where((p) => p.name.contains(query)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('السوبر ماركت')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            decoration: const InputDecoration(
                hintText: 'ابحث عن منتج',
                prefixIcon: Icon(Icons.search)),
            onChanged: (v) => setState(() => query = v),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: list.length,
            itemBuilder: (_, i) {
              final p = list[i];
              return ListTile(
                title: Text(p.name),
                subtitle: Text('${p.price} د.ع'),
                trailing: IconButton(
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () => setState(
                      () => cart[p] = (cart[p] ?? 0) + 1),
                ),
              );
            },
          ),
        ),
      ]),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text('المجموع: $total د.ع',
              style: const TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
