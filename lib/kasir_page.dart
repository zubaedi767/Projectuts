import 'package:flutter/material.dart';
import 'product_model.dart';

class KasirPage extends StatefulWidget {
  final List<Product> products;
  final Function(Product?) onShowForm;
  final Function(int) onDelete;
  final Function(Product) onAddToCart;

  const KasirPage({
    super.key,
    required this.products,
    required this.onShowForm,
    required this.onDelete,
    required this.onAddToCart,
  });

  @override
  State<KasirPage> createState() => _KasirPageState();
}

class _KasirPageState extends State<KasirPage> {
  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }

  // Variasi ikon untuk setiap kategori (semua ikon VALID di Flutter)
  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      // Kopi
      case 'espresso':
      case 'coffee':
        return Icons.local_cafe;
      case 'cappuccino':
        return Icons.coffee;
      case 'latte':
        return Icons.coffee_maker;
      case 'american':
        return Icons.emoji_food_beverage;
      
      // Non Kopi
      case 'chocolate':
        return Icons.icecream;
      case 'matcha':
        return Icons.grass;
      case 'vanilla':
        return Icons.brightness_5; // Diganti dari Icons.flower
      case 'taro':
        return Icons.brightness_low;
      
      // Teh
      case 'greentea':
        return Icons.eco;
      case 'blacktea':
        return Icons.forest;
      case 'milktea':
        return Icons.emoji_food_beverage;
      
      // Makanan
      case 'maincourse':
        return Icons.lunch_dining;
      case 'snack':
        return Icons.bakery_dining;
      case 'pastry':
        return Icons.cake;
      case 'dessert':
        return Icons.icecream;
      
      // Minuman Lain
      case 'freshjuice':
        return Icons.emoji_food_beverage;
      case 'smoothies':
        return Icons.local_drink;
      case 'frappe':
        return Icons.ac_unit;
      
      default:
        return Icons.restaurant_menu;
    }
  }

  // Variasi warna untuk setiap kategori
  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      // Kopi - Coklat
      case 'espresso':
      case 'coffee':
      case 'cappuccino':
      case 'latte':
      case 'american':
        return Colors.brown.shade700;
      
      // Non Kopi - Hijau/Kuning
      case 'chocolate':
        return Colors.brown.shade400;
      case 'matcha':
        return Colors.green.shade600;
      case 'vanilla':
        return Colors.amber.shade700;
      case 'taro':
        return Colors.purple.shade400;
      
      // Teh - Hijau
      case 'greentea':
        return Colors.green.shade800;
      case 'blacktea':
        return Colors.orange.shade800;
      case 'milktea':
        return Colors.teal.shade600;
      
      // Makanan - Merah/Oranye
      case 'maincourse':
        return Colors.deepOrange.shade700;
      case 'snack':
        return Colors.red.shade600;
      case 'pastry':
        return Colors.orange.shade600;
      case 'dessert':
        return Colors.pink.shade400;
      
      // Minuman Lain - Biru
      case 'freshjuice':
        return Colors.orange.shade500;
      case 'smoothies':
        return Colors.blue.shade600;
      case 'frappe':
        return Colors.cyan.shade600;
      
      default:
        return Colors.indigo;
    }
  }

  // Mendapatkan nama tampilan kategori
  String _getCategoryDisplayName(String category) {
    switch (category.toLowerCase()) {
      case 'espresso': return 'Espresso';
      case 'coffee': return 'Kopi';
      case 'cappuccino': return 'Cappuccino';
      case 'latte': return 'Latte';
      case 'american': return 'Americano';
      case 'chocolate': return 'Chocolate';
      case 'matcha': return 'Matcha';
      case 'vanilla': return 'Vanilla';
      case 'taro': return 'Taro';
      case 'greentea': return 'Green Tea';
      case 'blacktea': return 'Black Tea';
      case 'milktea': return 'Milk Tea';
      case 'maincourse': return 'Main Course';
      case 'snack': return 'Snack';
      case 'pastry': return 'Pastry';
      case 'dessert': return 'Dessert';
      case 'freshjuice': return 'Fresh Juice';
      case 'smoothies': return 'Smoothies';
      case 'frappe': return 'Frappe';
      default: return category.toUpperCase();
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.products.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.coffee_outlined,
                  size: 80,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(height: 16),
                Text(
                  "Belum ada menu cafe",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Klik tombol + untuk menambah menu",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: widget.products.length,
            itemBuilder: (context, index) {
              final item = widget.products[index];
              int priceAsInt = int.tryParse(item.price) ?? 0;
              Color categoryColor = _getCategoryColor(item.category);
              IconData categoryIcon = _getCategoryIcon(item.category);
              String displayCategory = _getCategoryDisplayName(item.category);

              return Dismissible(
                key: Key(item.name + index.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade400,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
                confirmDismiss: (direction) async {
                  return await showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: Row(
                        children: [
                          Icon(Icons.warning_rounded, color: Colors.red.shade600),
                          const SizedBox(width: 10),
                          const Text("Hapus Menu?"),
                        ],
                      ),
                      content: Text("Apakah Anda yakin ingin menghapus ${item.name} dari menu cafe?"),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          ),
                          child: const Text("Batal"),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(context, true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text("Hapus"),
                        ),
                      ],
                    ),
                  );
                },
                onDismissed: (direction) {
                  widget.onDelete(index);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${item.name} telah dihapus dari menu"),
                      backgroundColor: Colors.red.shade400,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(15),
                    shadowColor: categoryColor.withOpacity(0.2),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white,
                            categoryColor.withOpacity(0.1),
                          ],
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        leading: Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                categoryColor,
                                categoryColor.withOpacity(0.7),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: categoryColor.withOpacity(0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              categoryIcon,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                        title: Text(
                          item.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: categoryColor.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    categoryIcon,
                                    size: 12,
                                    color: categoryColor,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    displayCategory,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: categoryColor,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade100,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.attach_money,
                                    size: 14,
                                    color: Colors.green.shade700,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Rp ${_formatPrice(priceAsInt)}",
                                  style: TextStyle(
                                    color: Colors.green.shade700,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Tombol Add to Cart
                              IconButton(
                                icon: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.add_shopping_cart, 
                                    color: Colors.green, 
                                    size: 20,
                                  ),
                                ),
                                onPressed: () => widget.onAddToCart(item),
                                tooltip: "Tambah ke pesanan",
                              ),
                              const SizedBox(width: 4),
                              // Tombol Edit
                              IconButton(
                                icon: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.edit, 
                                    color: Colors.blue, 
                                    size: 20,
                                  ),
                                ),
                                onPressed: () => widget.onShowForm(item),
                                tooltip: "Edit menu",
                              ),
                              const SizedBox(width: 4),
                              // Tombol Hapus
                              IconButton(
                                icon: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade100,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.delete_outline, 
                                    color: Colors.red, 
                                    size: 20,
                                  ),
                                ),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      title: Row(
                                        children: [
                                          Icon(Icons.warning_rounded, color: Colors.red.shade600),
                                          const SizedBox(width: 10),
                                          const Text("Hapus Menu?"),
                                        ],
                                      ),
                                      content: Text("Apakah Anda yakin ingin menghapus ${item.name} dari menu cafe?"),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context),
                                          style: TextButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                          ),
                                          child: const Text("Batal"),
                                        ),
                                        ElevatedButton(
                                          onPressed: () {
                                            widget.onDelete(index);
                                            Navigator.pop(context);
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text("${item.name} telah dihapus dari menu"),
                                                backgroundColor: Colors.red.shade400,
                                                behavior: SnackBarBehavior.floating,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                              ),
                                            );
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.red,
                                            foregroundColor: Colors.white,
                                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                            shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                          child: const Text("Hapus"),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                tooltip: "Hapus menu",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
  }
}