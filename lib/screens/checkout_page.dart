import 'package:flutter/material.dart';
import 'package:ibitf_multilingual/services/cart_storage.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  List<Map<String, dynamic>> _items = [];
  final _addressController = TextEditingController();
  String _paymentMethod = "Cash on Delivery";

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

  void _placeOrder() {
    if (_addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter shipping address")),
      );
      return;
    }

    // Later: send to backend (orders collection)
    debugPrint("Placing order with:");
    debugPrint("Items: $_items");
    debugPrint("Total: $_total");
    debugPrint("Address: ${_addressController.text}");
    debugPrint("Payment: $_paymentMethod");

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✅ Order placed successfully!")),
    );

    // Optional: clear cart after order
    CartStorage.save([]);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
        backgroundColor: const Color(0xFFC9453E),
      ),
      body: _items.isEmpty
          ? const Center(
              child: Text("Your cart is empty", style: TextStyle(fontSize: 18)),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cart items summary
                  const Text("Order Summary",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ..._items.map((item) {
                    final price = (item['price'] as num).toDouble();
                    final discount = (item['discount'] as num).toDouble();
                    final discounted = price * (1 - discount / 100);

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 6),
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
                        subtitle: Text(
                            "₹${discounted.toStringAsFixed(2)} × ${item['qty']}"),
                        trailing: Text(
                          "₹${(discounted * (item['qty'] as int)).toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    );
                  }),
                  const Divider(height: 30),

                  // Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total:",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("₹${_total.toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Shipping Address
                  const Text("Shipping Address",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      hintText: "Enter full address",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 20),

                  // Payment Method
                  const Text("Payment Method",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _paymentMethod,
                    items: const [
                      DropdownMenuItem(
                          value: "Cash on Delivery",
                          child: Text("Cash on Delivery")),
                      DropdownMenuItem(
                          value: "Credit/Debit Card",
                          child: Text("Credit/Debit Card")),
                      DropdownMenuItem(
                          value: "UPI/Net Banking",
                          child: Text("UPI / Net Banking")),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _paymentMethod = value!;
                      });
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Place Order Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _placeOrder,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD32F2F),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Place Order",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ),
                  )
                ],
              ),
            ),
    );
  }
}
