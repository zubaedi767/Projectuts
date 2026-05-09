import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'product_model.dart';
import 'kasir_page.dart';
import 'profile_page.dart';
import 'checkout_page.dart';

void main() => runApp(const POSApp());

class POSApp extends StatelessWidget {
  const POSApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
    home: const MainPage(),
  );
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  List<Product> cart = []; // Keranjang belanja aman (inisialisasi awal)
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    // Inisialisasi Soal No. 1: Daftar Pertemuan 1-7
    products = List.generate(7, (index) => Product(
      id: index.toString(),
      name: "Menu Paket ${index + 1}",
      price: "25000",
      category: "menu ${index + 1}",
    ));
  }

  void _addToCart(Product product) {
    setState(() {
      int index = cart.indexWhere((item) => item.id == product.id);
      if (index >= 0) {
        cart[index].quantity++;
      } else {
        cart.add(Product(
          id: product.id,
          name: product.name,
          price: product.price,
          category: product.category,
          quantity: 1,
        ));
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${product.name} ditambah!"), duration: const Duration(milliseconds: 500))
    );
  }

  void _handleForm(Product? product) {
    final nameCtrl = TextEditingController(text: product?.name ?? "");
    final priceCtrl = TextEditingController(text: product?.price ?? "");
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 20, left: 20, right: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(product == null ? "Tambah Item" : "Edit Item", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: "Nama")),
            TextField(controller: priceCtrl, decoration: const InputDecoration(labelText: "Harga"), keyboardType: TextInputType.number),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (product == null) {
                    products.add(Product(id: DateTime.now().toString(), name: nameCtrl.text, price: priceCtrl.text, category: "Custom"));
                  } else {
                    product.name = nameCtrl.text;
                    product.price = priceCtrl.text;
                  }
                });
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("GoCashier POS"),
        centerTitle: true,
        // Di dalam file main.dart, cari bagian AppBar -> actions:
actions: [
  Padding(
    padding: const EdgeInsets.only(right: 15),
    child: Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.shopping_cart, size: 28),
          onPressed: () {
            // Berpindah ke halaman Checkout
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CheckoutPage(cart: cart),
              ),
            );
          },
        ),
        if (cart.isNotEmpty)
          Positioned(
            right: 0,
            top: 10,
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text('${cart.length}', 
                style: const TextStyle(color: Colors.white, fontSize: 10), 
                textAlign: TextAlign.center),
            ),
          )
      ],
    ),
  )
],
      ),
      body: _currentIndex == 0 
          ? KasirPage(
              products: products, 
              onShowForm: _handleForm, 
              onDelete: (idx) => setState(() => products.removeAt(idx)),
              onAddToCart: _addToCart,
            )
          : const ProfilePage(),
      floatingActionButton: _currentIndex == 0 
          ? FloatingActionButton(onPressed: () => _handleForm(null), child: const Icon(Icons.add)) 
          : null,
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          SalomonBottomBarItem(icon: const Icon(Icons.receipt), title: const Text("Kasir"), selectedColor: Colors.indigo),
          SalomonBottomBarItem(icon: const Icon(Icons.person), title: const Text("Profile"), selectedColor: Colors.teal),
        ],
      ),
    );
  }
}