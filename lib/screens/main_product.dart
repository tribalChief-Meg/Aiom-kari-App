// import 'package:flutter/material.dart';
// import 'burgermenu.dart';
// import 'homescreen.dart'; // if it's in the same folder

// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class MainProduct extends StatefulWidget {
//   final String productId;

//   const MainProduct({super.key, required this.productId});

//   @override
//   ProductState createState() => ProductState();
// }

// class ProductState extends State<MainProduct> {
//   Map<String, dynamic>? product;
//   bool isLoading = true;
//   final PageController _pageController = PageController();

//   @override
//   void initState() {
//     super.initState();
//     fetchProductDetails();
//   }

//   Future<void> fetchProductDetails() async {
//     try {
//       final response = await http.get(
//           Uri.parse('http://10.0.2.2:5001/api/products/${widget.productId}'));

//       if (response.statusCode == 200) {
//         setState(() {
//           product = json.decode(response.body);
//           isLoading = false;
//         });
//       } else {
//         throw Exception('Failed to load product');
//       }
//     } catch (e) {
//       debugPrint('❌ Error fetching product: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       endDrawer: const Burgermenu(),
//       body: Stack(
//         children: [
//           Column(
//             children: [
//               // ✅ Search Bar at the Top

//               Container(
//                 color: const Color(0xFFC9453E),
//                 padding: const EdgeInsets.only(
//                     top: 55, left: 16, right: 16, bottom: 15),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     // 🔙 Back Button
//                     GestureDetector(
//                       onTap: () {
//                         // Navigator.pushNamedAndRemoveUntil(
//                         //     context, '/homescreen', (_) => false);
//                         Navigator.pushAndRemoveUntil(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => const HomeScreen(initialIndex: 1), // 1 = Shop tab
//                             ),
//                             (route) => false,
//           );


//                       },
//                       child: const Icon(Icons.arrow_back,
//                           color: Colors.white, size: 26),
//                     ),
//                     const SizedBox(width: 12),

//                     // 🔎 Search Bar + Burger Menu
//                     Expanded(
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           // 🔍 Search Bar
//                           Expanded(
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 borderRadius: BorderRadius.circular(25),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: const Color(0x0D000000),
//                                     blurRadius: 5,
//                                     offset: const Offset(0, 3),
//                                   ),
//                                 ],
//                               ),
//                               child: TextField(
//                                 decoration: InputDecoration(
//                                   hintText: 'Search...',
//                                   hintStyle:
//                                       const TextStyle(color: Colors.black45),
//                                   filled: true,
//                                   fillColor: Colors.white,
//                                   contentPadding:
//                                       const EdgeInsets.symmetric(vertical: 12),
//                                   border: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(25),
//                                     borderSide: BorderSide.none,
//                                   ),
//                                   prefixIcon: const Icon(Icons.search,
//                                       color: Colors.black54),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 10),

//                           // 🍔 Open End Drawer
//                           Builder(
//                             builder: (context) {
//                               return Container(
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.white.withAlpha(50),
//                                 ),
//                                 child: IconButton(
//                                   icon: const Icon(Icons.menu,
//                                       color: Colors.white, size: 26),
//                                   onPressed: () {
//                                     Scaffold.of(context).openEndDrawer();
//                                   },
//                                 ),
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // ✅ Expanded: Ensures Full Scrollable Product Content
//               Expanded(
//                 child: isLoading
//                     ? const Center(child: CircularProgressIndicator())
//                     : product == null
//                         ? const Center(
//                             child: Text("Product not found",
//                                 style: TextStyle(fontSize: 18)))
//                         : SingleChildScrollView(
//                             padding: const EdgeInsets.only(
//                                 bottom: 100), // Space for buttons
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 SizedBox(
//                                   height: 350,
//                                   child: PageView.builder(
//                                     controller: _pageController,
//                                     itemCount: product!['images'].length,
//                                     itemBuilder: (context, index) => Padding(
//                                       padding: const EdgeInsets.all(
//                                           10.0), // Padding around the image
//                                       child: ClipRRect(
//                                         borderRadius: BorderRadius.circular(
//                                             8), // Rounded corners
//                                         child: Image.network(
//                                           'http://10.0.2.2:5001${product!['images'][index]}',
//                                           fit: BoxFit.cover,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 Padding(
//                                   padding: const EdgeInsets.all(16),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       // ✅ Product Name
//                                       Text(
//                                         product!['name'],
//                                         style: const TextStyle(
//                                             fontSize: 24,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       const SizedBox(height: 8),

//                                       // ✅ Rating and Reviews
//                                       Row(
//                                         children: [
//                                           const Icon(Icons.star,
//                                               color: Colors.amber),
//                                           const SizedBox(width: 4),
//                                           Text(
//                                             "${product!['rating']} (${product!['numReviews']} ratings)",
//                                             style: const TextStyle(
//                                                 color: Colors.grey),
//                                           ),
//                                         ],
//                                       ),

//                                       const SizedBox(height: 12),

//                                       // ✅ Price, Discount & Stock
//                                       Row(
//                                         children: [
//                                           Text(
//                                             "₹${(product!['actualPrice'] * (1 - product!['discountPercentage'] / 100)).toStringAsFixed(2)}",
//                                             style: const TextStyle(
//                                                 fontSize: 22,
//                                                 fontWeight: FontWeight.bold,
//                                                 color: Colors.green),
//                                           ),
//                                           const SizedBox(width: 10),
//                                           Text(
//                                             "₹${product!['actualPrice'].toStringAsFixed(2)}",
//                                             style: const TextStyle(
//                                                 decoration:
//                                                     TextDecoration.lineThrough,
//                                                 color: Colors.grey,
//                                                 fontSize: 18),
//                                           ),
//                                           const SizedBox(width: 10),
//                                           Text(
//                                             "${product!['discountPercentage']}% off",
//                                             style: const TextStyle(
//                                                 fontSize: 16,
//                                                 color: Colors.red),
//                                           ),
//                                         ],
//                                       ),

//                                       const SizedBox(height: 8),

//                                       // ✅ Stock Availability
//                                       Text(
//                                         product!['countInStock'] > 0
//                                             ? "In Stock (${product!['countInStock']} items available)"
//                                             : "Out of Stock",
//                                         style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.w500,
//                                           color: product!['countInStock'] > 0
//                                               ? Colors.green
//                                               : Colors.red,
//                                         ),
//                                       ),

//                                       const SizedBox(height: 16),

//                                       // ✅ Description Section
//                                       const Text("Description:",
//                                           style: TextStyle(
//                                               fontSize: 20,
//                                               fontWeight: FontWeight.bold)),
//                                       const SizedBox(height: 8),
//                                       Text(
//                                         product!['description'],
//                                         style: const TextStyle(fontSize: 18),
//                                         textAlign: TextAlign.justify,
//                                       ),
//                                       const SizedBox(height: 0),

//                                       // ✅ Product Details Section
//                                       const Text("Product Details",
//                                           style: TextStyle(
//                                               fontSize: 20,
//                                               fontWeight: FontWeight.bold)),
//                                       const SizedBox(height: 8),
//                                       if (product!['detail'] != null)
//                                         Card(
//                                           elevation: 2,
//                                           shape: RoundedRectangleBorder(
//                                               borderRadius:
//                                                   BorderRadius.circular(10)),
//                                           child: Padding(
//                                             padding: const EdgeInsets.all(12),
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: product!['detail']
//                                                   .entries
//                                                   .map<Widget>((entry) {
//                                                 return Padding(
//                                                   padding: const EdgeInsets
//                                                       .symmetric(vertical: 6),
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       Text(entry.key,
//                                                           style: const TextStyle(
//                                                               fontSize: 18,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .bold)),
//                                                       const SizedBox(height: 4),
//                                                       Text(entry.value,
//                                                           style:
//                                                               const TextStyle(
//                                                                   fontSize: 18,
//                                                                   color: Colors
//                                                                       .black),
//                                                           textAlign: TextAlign
//                                                               .justify),
//                                                     ],
//                                                   ),
//                                                 );
//                                               }).toList(),
//                                             ),
//                                           ),
//                                         ),

//                                       const SizedBox(height: 25),

//                                       // ✅ Modern Review Section
//                                       Padding(
//                                         padding: const EdgeInsets.only(left: 9),
//                                         child: Text(
//                                           "Customer Reviews",
//                                           style: TextStyle(
//                                             fontSize: 22,
//                                             fontWeight: FontWeight.bold,
//                                             color: Color.fromARGB(255, 0, 0, 0),
//                                           ),
//                                         ),
//                                       ),

//                                       const SizedBox(height: 12),

//                                       if (product!['reviews'] != null &&
//                                           product!['reviews'].isNotEmpty)
//                                         ListView.separated(
//                                           shrinkWrap: true,
//                                           physics:
//                                               const NeverScrollableScrollPhysics(),
//                                           itemCount: product!['reviews'].length,
//                                           separatorBuilder: (_, __) =>
//                                               const SizedBox(height: 12),
//                                           itemBuilder: (context, index) {
//                                             final review =
//                                                 product!['reviews'][index];
//                                             return Container(
//                                               decoration: BoxDecoration(
//                                                 color: Colors.white,
//                                                 borderRadius:
//                                                     BorderRadius.circular(16),
//                                                 boxShadow: [
//                                                   BoxShadow(
//                                                     color: Color(0x0D000000),
//                                                     blurRadius: 8,
//                                                     offset: const Offset(0, 4),
//                                                   ),
//                                                 ],
//                                               ),
//                                               padding: const EdgeInsets.all(16),
//                                               child: Column(
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   // Name + Rating Row
//                                                   Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .spaceBetween,
//                                                     children: [
//                                                       Text(
//                                                         review['name'],
//                                                         style: const TextStyle(
//                                                           fontWeight:
//                                                               FontWeight.w600,
//                                                           fontSize: 16,
//                                                         ),
//                                                       ),
//                                                       Row(
//                                                         children: List.generate(
//                                                             5, (starIndex) {
//                                                           return Icon(
//                                                             starIndex <
//                                                                     review[
//                                                                         'rating']
//                                                                 ? Icons.star
//                                                                 : Icons
//                                                                     .star_border,
//                                                             color: Colors.amber,
//                                                             size: 20,
//                                                           );
//                                                         }),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   const SizedBox(height: 8),

//                                                   // Review Comment
//                                                   Text(
//                                                     review['comment'],
//                                                     style: const TextStyle(
//                                                       fontSize: 15,
//                                                       color: Colors.black87,
//                                                       height: 1.4,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           },
//                                         )
//                                       else
//                                         Container(
//                                           margin: const EdgeInsets.only(top: 8),
//                                           padding: const EdgeInsets.all(16),
//                                           decoration: BoxDecoration(
//                                             color: const Color(0xFFF9F9F9),
//                                             borderRadius:
//                                                 BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 color: Colors.grey.shade300),
//                                           ),
//                                           child: const Center(
//                                             child: Text(
//                                               "No reviews yet. Be the first to review!",
//                                               style: TextStyle(
//                                                   fontSize: 15,
//                                                   color: Colors.black),
//                                             ),
//                                           ),
//                                         ),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//               ),
//             ],
//           ),

//           // ✅ Fixed Bottom "Add to Cart" & "Buy Now" Buttons
//           Positioned(
//             bottom: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(color: Colors.black.withAlpha(50), blurRadius: 5)
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () {
//                         // TODO: Implement Add to Cart Functionality
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFFFF9800), // Deep Orange
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 16), // ✅ Increased Padding
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                                 BorderRadius.circular(12)), // ✅ Rounded Corners
//                         elevation: 4, // ✅ Smooth Press Effect
//                       ),
//                       child: const Text("Add to Cart",
//                           style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white)),
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () {
//                         // TODO: Implement Buy Now Functionality

//                         //
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFFD32F2F), // Vibrant Red
//                         padding: const EdgeInsets.symmetric(
//                             vertical: 16), // ✅ Increased Padding
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                                 BorderRadius.circular(12)), // ✅ Rounded Corners
//                         elevation: 4, // ✅ Smooth Press Effect
//                       ),
//                       child: const Text("Buy Now",
//                           style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white)),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
