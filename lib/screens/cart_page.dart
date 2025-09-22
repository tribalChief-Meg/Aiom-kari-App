import 'package:flutter/material.dart';
import 'package:ibitf_multilingual/services/cart_storage.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<Map<String, dynamic>> _items = [];

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final items = await CartStorage.load();
    setState(() {
      _items = items;
    });
  }

  Future<void> _updateQty(int index, int change) async {
    final newQty = (_items[index]['qty'] as int) + change;
    if (newQty <= 0) {
      _items.removeAt(index);
    } else {
      _items[index]['qty'] = newQty;
    }
    await CartStorage.save(_items);
    setState(() {});
  }

  Future<void> _removeItem(int index) async {
    _items.removeAt(index);
    await CartStorage.save(_items);
    setState(() {});
  }

  double get _total {
    double total = 0;
    for (final item in _items) {
      final price = (item['price'] as num).toDouble();
      final discount = (item['discount'] as num).toDouble();
      final discounted = price * (1 - discount / 100);
      total += discounted * (item['qty'] as int);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      return const Center(
        child: Text("🛒 Your cart is empty", style: TextStyle(fontSize: 18)),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              final price = (item['price'] as num).toDouble();
              final discount = (item['discount'] as num).toDouble();
              final discounted = price * (1 - discount / 100);

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: (item['image'] as String).isNotEmpty
                      ? Image.network(
                          'http://10.0.2.2:5001${item['image']}',
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.image_not_supported),
                  title: Text(item['name']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("₹${discounted.toStringAsFixed(2)} each"),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => _updateQty(index, -1),
                          ),
                          Text("${item['qty']}", style: const TextStyle(fontSize: 16)),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () => _updateQty(index, 1),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _removeItem(index),
                  ),
                ),
              );
            },
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Color(0x22000000), blurRadius: 6, offset: Offset(0, -2))],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Total: ₹${_total.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Proceed to Checkout (not implemented yet)")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD32F2F),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Checkout", style: TextStyle(fontSize: 16, color: Colors.white)),
              )
            ],
          ),
        )
      ],
    );
  }
}
