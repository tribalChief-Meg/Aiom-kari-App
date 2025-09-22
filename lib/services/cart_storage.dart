// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

// class CartStorage {
//   static const _key = 'cart_items_v1';

//   // Load cart items
//   static Future<List<Map<String, dynamic>>> load() async {
//     final prefs = await SharedPreferences.getInstance();
//     final raw = prefs.getString(_key);
//     if (raw == null) return [];
//     final List decoded = json.decode(raw);
//     return decoded.cast<Map<String, dynamic>>();
//   }

//   // Save cart items
//   static Future<void> save(List<Map<String, dynamic>> items) async {
//     await prefs.setString(_key, json.encode(items));
//   }

//   // Add or increment a product
//   static Future<void> addItem(Map<String, dynamic> product, {int qty = 1}) async {
//     final items = await load();
//     final idx = items.indexWhere((e) => e['productId'] == product['_id']);
//     if (idx == -1) {
//       items.add({
//         'productId': product['_id'],
//         'name': product['name'],
//         'image': (product['images'] as List).isNotEmpty ? product['images'][0] : '',
//         'price': product['actualPrice'],
//         'discount': product['discountPercentage'],
//         'qty': qty,
//       });
//     } else {
//       items[idx]['qty'] = (items[idx]['qty'] as int) + qty;
//     }
//     await save(items);
//   }
// }

// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';

// class CartStorage {
//   static const _key = 'cart_items_v1';

//   // Load cart items
//   static Future<List<Map<String, dynamic>>> load() async {
//     final prefs = await SharedPreferences.getInstance();
//     final raw = prefs.getString(_key);
//     if (raw == null) return [];
//     final List decoded = json.decode(raw);
//     return decoded.cast<Map<String, dynamic>>();
//   }

//   // Save cart items
//   static Future<void> save(List<Map<String, dynamic>> items) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_key, json.encode(items));
//   }

//   // Add or increment a product
//   static Future<void> addItem(Map<String, dynamic> product, {int qty = 1}) async {
//     final items = await load();
//     final idx = items.indexWhere((e) => e['productId'] == product['_id']);
//     if (idx == -1) {
//       items.add({
//         'productId': product['_id'],
//         'name': product['name'],
//         'image': (product['images'] as List).isNotEmpty ? product['images'][0] : '',
//         'price': product['actualPrice'],
//         'discount': product['discountPercentage'],
//         'qty': qty,
//       });
//     } else {
//       items[idx]['qty'] = (items[idx]['qty'] as int) + qty;
//     }
//     await save(items);
//   }
// }

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartStorage {
  static const _key = 'cart_items_v1';

  static Future<List<Map<String, dynamic>>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final List decoded = json.decode(raw);
    return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static Future<void> save(List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, json.encode(items));
  }

  static Future<void> addItem(Map<String, dynamic> product, {int qty = 1}) async {
    final items = await load();
    final idx = items.indexWhere((e) => e['productId'] == product['_id']);
    if (idx == -1) {
      items.add({
        'productId': product['_id'],
        'name': product['name'],
        'image': (product['images'] as List).isNotEmpty ? product['images'][0] : '',
        'price': product['actualPrice'],
        'discount': product['discountPercentage'],
        'qty': qty,
      });
    } else {
      items[idx]['qty'] = (items[idx]['qty'] as int) + qty;
    }
    await save(items);
  }
}
