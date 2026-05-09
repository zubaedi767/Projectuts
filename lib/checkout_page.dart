import 'package:flutter/material.dart';
import 'product_model.dart';

class CheckoutPage extends StatefulWidget {
  final List<Product> cart;

  const CheckoutPage({super.key, required this.cart});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  // Variabel untuk pilihan
  String _selectedPaymentMethod = 'cash';
  String _selectedDeliveryMethod = 'standard';
  bool _usePoints = false;
  bool _sendReceipt = true;
  bool _agreeTerms = false;
  
  // Fungsi Hitung Total
  int calculateTotal() {
    int subtotal = widget.cart.fold(0, (sum, item) {
      int priceInt = int.tryParse(item.price) ?? 0;
      return sum + (priceInt * item.quantity);
    });
    
    // Diskon poin 10%
    if (_usePoints) {
      int discount = (subtotal * 0.1).toInt();
      subtotal -= discount;
    }
    
    return subtotal > 0 ? subtotal : 0;
  }
  
  int getSubtotal() {
    return widget.cart.fold(0, (sum, item) {
      int priceInt = int.tryParse(item.price) ?? 0;
      return sum + (priceInt * item.quantity);
    });
  }
  
  int getDiscount() {
    if (_usePoints) {
      return (getSubtotal() * 0.1).toInt();
    }
    return 0;
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }
  
  // Dialog sukses
  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Text("Pembayaran Berhasil"),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Terima kasih telah berbelanja!"),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text("Rp ${_formatPrice(calculateTotal())}",
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Text(_selectedPaymentMethod == "cash" ? "Tunai" : 
                      _selectedPaymentMethod == "qris" ? "QRIS" : "Transfer Bank",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                widget.cart.clear();
                _usePoints = false;
                _agreeTerms = false;
              });
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Selesai"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          "Checkout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: widget.cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text("Keranjang Kosong", style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  Text("Tambahkan produk terlebih dahulu", style: TextStyle(fontSize: 14, color: Colors.grey.shade500)),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text("Kembali Belanja"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                  ),
                ],
              ),
            )
          // BUNGKUS DENGAN SingleChildScrollView DI SINI
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Daftar Produk
                  // EXPANDED DIHAPUS, DIGANTI DENGAN shrinkWrap & physics
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.cart.length,
                    itemBuilder: (context, index) {
                      final item = widget.cart[index];
                      int priceInt = int.tryParse(item.price) ?? 0;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.08),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Gambar Produk
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.indigo.shade400, Colors.indigo.shade600],
                                ),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  bottomLeft: Radius.circular(16),
                                ),
                              ),
                              child: const Center(
                                child: Icon(Icons.fastfood, color: Colors.white, size: 30),
                              ),
                            ),
                            // Detail Produk
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                    Text("Rp ${_formatPrice(priceInt)}", 
                                      style: TextStyle(color: Colors.green.shade600, fontWeight: FontWeight.w600)),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.indigo.shade50,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(item.category, style: TextStyle(fontSize: 10, color: Colors.indigo.shade700)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            // Quantity Control
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Total", style: TextStyle(fontSize: 10, color: Colors.grey.shade500)),
                                  const SizedBox(height: 4),
                                  Text("Rp ${_formatPrice(priceInt * item.quantity)}",
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.indigo)),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      _buildQuantityButton(
                                        icon: Icons.remove,
                                        color: Colors.orange,
                                        onTap: () {
                                          setState(() {
                                            if (item.quantity > 1) item.quantity--;
                                            else widget.cart.removeAt(index);
                                          });
                                        },
                                      ),
                                      const SizedBox(width: 10),
                                      Text("${item.quantity}", style: const TextStyle(fontWeight: FontWeight.bold)),
                                      const SizedBox(width: 10),
                                      _buildQuantityButton(
                                        icon: Icons.add,
                                        color: Colors.green,
                                        onTap: () => setState(() => item.quantity++),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Tombol Hapus
                            Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: _buildQuantityButton(
                                icon: Icons.delete_outline,
                                color: Colors.red,
                                onTap: () => setState(() => widget.cart.removeAt(index)),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  // Bottom Sheet (Form Pilihan & Total)
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.15),
                          blurRadius: 15,
                          offset: const Offset(0, -3),
                        ),
                      ],
                    ),
                    // SingleChildScrollView INTERNAL DIHAPUS, LANGSUNG GUNAKAN Column
                    child: Column(
                      children: [
                        // Handle Bar
                        Container(
                          margin: const EdgeInsets.only(top: 12),
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        
                        // Metode Pengiriman
                        _buildOptionSection(
                          title: "Metode Pengiriman",
                          children: [
                            _buildRadioOption(
                              value: "standard",
                              groupValue: _selectedDeliveryMethod,
                              label: "Standard (3-5 hari)",
                              price: "Rp 0",
                              onChanged: (value) {
                                setState(() {
                                  _selectedDeliveryMethod = value;
                                });
                              },
                            ),
                            _buildRadioOption(
                              value: "express",
                              groupValue: _selectedDeliveryMethod,
                              label: "Express (1-2 hari)",
                              price: "Rp 20.000",
                              onChanged: (value) {
                                setState(() {
                                  _selectedDeliveryMethod = value;
                                });
                              },
                            ),
                            _buildRadioOption(
                              value: "pickup",
                              groupValue: _selectedDeliveryMethod,
                              label: "Ambil di Toko",
                              price: "Gratis",
                              onChanged: (value) {
                                setState(() {
                                  _selectedDeliveryMethod = value;
                                });
                              },
                            ),
                          ],
                        ),
                        
                        const Divider(height: 1, thickness: 1),
                        
                        // Metode Pembayaran
                        _buildOptionSection(
                          title: "Metode Pembayaran",
                          children: [
                            _buildRadioOption(
                              value: "cash",
                              groupValue: _selectedPaymentMethod,
                              label: "Tunai (Cash)",
                              subtitle: "Bayar langsung saat diterima",
                              onChanged: (value) {
                                setState(() {
                                  _selectedPaymentMethod = value;
                                });
                              },
                            ),
                            _buildRadioOption(
                              value: "qris",
                              groupValue: _selectedPaymentMethod,
                              label: "QRIS",
                              subtitle: "Scan menggunakan aplikasi bank",
                              onChanged: (value) {
                                setState(() {
                                  _selectedPaymentMethod = value;
                                });
                              },
                            ),
                            _buildRadioOption(
                              value: "transfer",
                              groupValue: _selectedPaymentMethod,
                              label: "Transfer Bank",
                              subtitle: "BCA, Mandiri, BRI, BNI",
                              onChanged: (value) {
                                setState(() {
                                  _selectedPaymentMethod = value;
                                });
                              },
                            ),
                          ],
                        ),
                        
                        const Divider(height: 1, thickness: 1),
                        
                        // Opsi Lainnya
                        _buildOptionSection(
                          title: "Opsi Lainnya",
                          children: [
                            _buildCheckboxOption(
                              value: _usePoints,
                              label: "Gunakan Poin Member",
                              subtitle: "Diskon 10%",
                              onChanged: (value) {
                                setState(() {
                                  _usePoints = value;
                                });
                              },
                            ),
                            _buildCheckboxOption(
                              value: _sendReceipt,
                              label: "Kirim Nota ke Email",
                              subtitle: "Nota akan dikirim ke email terdaftar",
                              onChanged: (value) {
                                setState(() {
                                  _sendReceipt = value;
                                });
                              },
                            ),
                            _buildCheckboxOption(
                              value: _agreeTerms,
                              label: "Syarat & Ketentuan",
                              subtitle: "Saya setuju dengan syarat dan ketentuan",
                              onChanged: (value) {
                                setState(() {
                                  _agreeTerms = value;
                                });
                              },
                            ),
                          ],
                        ),
                        
                        const Divider(height: 1, thickness: 1),
                        
                        // Total Pembayaran
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.indigo.shade50,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          child: Column(
                            children: [
                              _buildPriceRow("Subtotal", getSubtotal()),
                              if (getDiscount() > 0) 
                                _buildPriceRow("Diskon Poin", -getDiscount(), isDiscount: true),
                              const SizedBox(height: 12),
                              const Divider(),
                              const SizedBox(height: 12),
                              _buildPriceRow("Total Pembayaran", calculateTotal(), isTotal: true),
                              const SizedBox(height: 20),
                              // Tombol Bayar
                              SizedBox(
                                width: double.infinity,
                                height: 55,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _agreeTerms ? Colors.indigo : Colors.grey,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  onPressed: _agreeTerms ? _showSuccessDialog : null,
                                  child: const Text(
                                    "BAYAR SEKARANG",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
  
  // Widget untuk section
  Widget _buildOptionSection({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
  
  // Widget untuk Radio Option
  Widget _buildRadioOption({
    required String value,
    required String groupValue,
    required String label,
    String? subtitle,
    String? price,
    required Function(String) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Radio<String>(
            value: value,
            groupValue: groupValue,
            onChanged: (val) => onChanged(val!),
            activeColor: Colors.indigo,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 14)),
                if (subtitle != null)
                  Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          ),
          if (price != null)
            Text(price, 
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.indigo.shade700,
              ),
            ),
        ],
      ),
    );
  }
  
  // Widget untuk Checkbox Option
  Widget _buildCheckboxOption({
    required bool value,
    required String label,
    required String subtitle,
    required Function(bool) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: (val) => onChanged(val!),
            activeColor: Colors.indigo,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 14)),
                Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  // Widget untuk Quantity Button
  Widget _buildQuantityButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
  
  // Widget untuk Price Row
  Widget _buildPriceRow(String label, int amount, {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            amount < 0 ? "- Rp ${_formatPrice(amount.abs())}" : "Rp ${_formatPrice(amount)}",
            style: TextStyle(
              fontSize: isTotal ? 20 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isDiscount ? Colors.green : (isTotal ? Colors.indigo : Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}