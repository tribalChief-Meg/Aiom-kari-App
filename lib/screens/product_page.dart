// import 'package:ibitf_multilingual/services/cart_storage.dart';
// import 'package:flutter/material.dart';
// import 'burgermenu.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';


// class Productpage extends StatefulWidget {
//   final String productId;

//   const Productpage({super.key, required this.productId});

//   @override
//   ProductState createState() => ProductState();
// }

// class ProductState extends State<Productpage> {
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

//     final Map<String, dynamic>? args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
//     final String source = (args?['source'] as String?) ?? 'home';

//     // ---- typed locals from product (null-safe) ----
//     final num price = (product?['actualPrice'] as num?) ?? 0;
//     final num disc  = (product?['discountPercentage'] as num?) ?? 0;
//     final double finalPrice = (price * (1 - disc / 100)).toDouble();

//     final Map<String, dynamic> details = Map<String, dynamic>.from(product?['detail'] ?? {});

//     final List images   = (product?['images'] as List?) ?? const [];
//     final List reviews  = (product?['reviews'] as List?) ?? const [];
//     final int countInStock = (product?['countInStock'] as num?)?.toInt() ?? 0;


//     return PopScope(

//       canPop: false, // intercept default so we can return a result
//       onPopInvokedWithResult: (didPop, result) {
//       if (!didPop) {
//         Navigator.pop(context, {'source': source});
//       }
//     },
    
//       child: Scaffold(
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
//                         Navigator.pop(context, {'source': source});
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
//                                     height: 350,
//                                     child: images.isNotEmpty
//                                         ? PageView.builder(
//                                             controller: _pageController,
//                                             itemCount: images.length,
//                                             itemBuilder: (context, index) => Padding(
//                                               padding: const EdgeInsets.all(10.0),
//                                               child: ClipRRect(
//                                                 borderRadius: BorderRadius.circular(8),
//                                                 child: Image.network(
//                                                   'http://10.0.2.2:5001${images[index]}',
//                                                   fit: BoxFit.cover,
//                                                   errorBuilder: (context, _, __) => const Center(
//                                                     child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         : const Center(
//                                             child: Text(
//                                               'No images',
//                                               style: TextStyle(fontSize: 16, color: Colors.black54),
//                                             ),
//                                           ),
//                                   ),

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
//                                             "₹${finalPrice.toStringAsFixed(2)}", // safe double
//                                             style: const TextStyle(
//                                               fontSize: 22,
//                                               fontWeight: FontWeight.bold,
//                                               color: Colors.green,
//                                             ),
//                                           ),
//                                           const SizedBox(width: 10),
//                                           Text(
//                                             "₹${price.toStringAsFixed(2)}", // safe double from num
//                                             style: const TextStyle(
//                                               decoration: TextDecoration.lineThrough,
//                                               color: Colors.grey,
//                                               fontSize: 18,
//                                             ),
//                                           ),
//                                           const SizedBox(width: 10),
//                                           Text(
//                                             "${disc.toString()}% off", // safe num->string
//                                             style: const TextStyle(fontSize: 16, color: Colors.red),
//                                           ),
//                                         ],
//                                       ),


//                                       const SizedBox(height: 8),

//                                       // ✅ Stock Availability
//                                       Text(
//                                         countInStock > 0
//                                             ? "In Stock ($countInStock items available)"
//                                             : "Out of Stock",
//                                         style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.w500,
//                                           color: countInStock > 0 ? Colors.green : Colors.red,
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
//                                           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                                       const SizedBox(height: 8),

//                                       if (details.isNotEmpty)
//                                         Card(
//                                           elevation: 2,
//                                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//                                           child: Padding(
//                                             padding: const EdgeInsets.all(12),
//                                             child: Column(
//                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                               children: details.entries.map<Widget>((entry) {
//                                                 final String k = entry.key.toString();
//                                                 final String v = entry.value?.toString() ?? '-';
//                                                 return Padding(
//                                                   padding: const EdgeInsets.symmetric(vertical: 6),
//                                                   child: Column(
//                                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                                     children: [
//                                                       Text(k, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                                                       const SizedBox(height: 4),
//                                                       Text(v, style: const TextStyle(fontSize: 18), textAlign: TextAlign.justify),
//                                                     ],
//                                                   ),
//                                                 );
//                                               }).toList(),
//                                             ),
//                                           ),
//                                         ),


//                                       const SizedBox(height: 25),

//                                       // ✅ Modern Review Section
//                                       const Padding(
//                                         padding: EdgeInsets.only(left: 9),
//                                         child: Text(
//                                           "Customer Reviews",
//                                           style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF000000)),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 12),

//                                       if (reviews.isNotEmpty)
//                                         ListView.separated(
//                                           shrinkWrap: true,
//                                           physics: const NeverScrollableScrollPhysics(),
//                                           itemCount: reviews.length,
//                                           separatorBuilder: (_, __) => const SizedBox(height: 12),
//                                           itemBuilder: (context, index) {
//                                             final review = reviews[index] as Map? ?? const {};
//                                             final String name = review['name']?.toString() ?? 'Anonymous';
//                                             final int rating = (review['rating'] as num?)?.toInt() ?? 0;
//                                             final String comment = review['comment']?.toString() ?? '';

//                                             return Container(
//                                               decoration: BoxDecoration(
//                                                 color: Colors.white,
//                                                 borderRadius: BorderRadius.circular(16),
//                                                 boxShadow: const [BoxShadow(color: Color(0x1A000000), blurRadius: 8, offset: Offset(0, 4))],
//                                               ),
//                                               padding: const EdgeInsets.all(16),
//                                               child: Column(
//                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                 children: [
//                                                   // Name + Rating Row
//                                                   Row(
//                                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                     children: [
//                                                       Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
//                                                       Row(
//                                                         children: List.generate(5, (i) {
//                                                           return Icon(i < rating ? Icons.star : Icons.star_border, color: Colors.amber, size: 20);
//                                                         }),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   const SizedBox(height: 8),
//                                                   Text(
//                                                     comment.isNotEmpty ? comment : 'No comment provided.',
//                                                     style: const TextStyle(fontSize: 15, color: Colors.black87, height: 1.4),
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
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(color: Colors.grey),
//                                           ),
//                                           child: const Center(
//                                             child: Text("No reviews yet. Be the first to review!", style: TextStyle(fontSize: 15, color: Colors.black)),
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
//                       // onPressed: () {
//                        onPressed: () {
//                     if (product == null) return;

//                     // show snackbar immediately (no await gap)
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text('Added to Cart')),
//                     );

//                     // save cart in background (no context needed here)
//                     CartStorage.addItem(product!, qty: 1);
//                   },


//                       //},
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
//                      onPressed: () {
//                         if (product == null) return;

//                         // first pop (uses context, before await)
//                         Navigator.pop(context, {'goToCart': true});

//                         // then save in background
//                         CartStorage.addItem(product!, qty: 1);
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
//     )
//     );
//   }
  
// }


import 'package:ibitf_multilingual/services/cart_storage.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'burgermenu.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Productpage extends StatefulWidget {
  final String productId;

  const Productpage({super.key, required this.productId});

  @override
  State<Productpage> createState() => ProductPageState();
}

class ProductPageState extends State<Productpage> {
  Map<String, dynamic>? product;
  bool isLoading = true;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    fetchProductDetails();
  }

  Future<void> fetchProductDetails() async {
    try {
      final response = await http
          .get(Uri.parse('http://10.0.2.2:5001/api/products/${widget.productId}'));

      if (response.statusCode == 200) {
        setState(() {
          product = json.decode(response.body);
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load product');
      }
    } catch (e) {
      debugPrint('❌ Error fetching product: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final num price = (product?['actualPrice'] as num?) ?? 0;
    final num disc = (product?['discountPercentage'] as num?) ?? 0;
    final double finalPrice = (price * (1 - disc / 100)).toDouble();

    final List images = (product?['images'] as List?) ?? const [];
    final List reviews = (product?['reviews'] as List?) ?? const [];
    final int countInStock = (product?['countInStock'] as num?)?.toInt() ?? 0;
    final Map<String, dynamic> details =
        Map<String, dynamic>.from(product?['detail'] ?? {});

    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const Burgermenu(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : product == null
              ? const Center(child: Text("Product not found"))
              : CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      pinned: true,
                      floating: true,
                      expandedHeight: 320,
                      backgroundColor: Colors.white,
                      iconTheme: const IconThemeData(color: Colors.black),
                      flexibleSpace: FlexibleSpaceBar(
                        background: images.isNotEmpty
                            ? Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  CarouselSlider(
                                    items: images
                                        .map((img) => ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              child: Image.network(
                                                'http://10.0.2.2:5001$img',
                                                fit: BoxFit.cover,
                                                width: double.infinity,
                                              ),
                                            ))
                                        .toList(),
                                    options: CarouselOptions(
                                      height: 320,
                                      enlargeCenterPage: true,
                                      autoPlay: true,
                                      viewportFraction: 1,
                                      onPageChanged: (index, _) {
                                        setState(() => _currentIndex = index);
                                      },
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: images.asMap().entries.map((entry) {
                                      return Container(
                                        width: 8,
                                        height: 8,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 3, vertical: 8),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: _currentIndex == entry.key
                                              ? Colors.redAccent
                                              : Colors.grey.shade400,
                                        ),
                                      );
                                    }).toList(),
                                  )
                                ],
                              )
                            : const Center(child: Text("No images")),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(product!['name'],
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.bold)),

                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber),
                                const SizedBox(width: 6),
                                Text("${product!['rating']} "
                                    "(${product!['numReviews']} ratings)"),
                              ],
                            ),

                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text("₹${finalPrice.toStringAsFixed(2)}",
                                    style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green)),
                                const SizedBox(width: 10),
                                Text("₹${price.toStringAsFixed(2)}",
                                    style: const TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                        color: Colors.grey)),
                                const SizedBox(width: 10),
                                Text("${disc.toString()}% off",
                                    style: const TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.w500)),
                              ],
                            ),

                            const SizedBox(height: 12),
                            Text(
                              countInStock > 0
                                  ? "In Stock ($countInStock available)"
                                  : "Out of Stock",
                              style: TextStyle(
                                color: countInStock > 0
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            const SizedBox(height: 20),
                            Text("Description",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text(product!['description'],
                                textAlign: TextAlign.justify),

                            const SizedBox(height: 20),
                            Text("Product Details",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 10),
                            if (details.isNotEmpty)
                              Card(
                                elevation: 2,
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    children: details.entries
                                        .map((e) => ListTile(
                                              dense: true,
                                              title: Text(e.key,
                                                  style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              subtitle: Text(e.value.toString()),
                                            ))
                                        .toList(),
                                  ),
                                ),
                              ),

                            const SizedBox(height: 25),
                            Text("Customer Reviews",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold)),

                            const SizedBox(height: 12),
                            if (reviews.isEmpty)
                              const Text("No reviews yet.")
                            else
                              ...reviews.map((r) {
                                final review = r as Map;
                                return Card(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  child: ListTile(
                                    title: Text(review['name'] ?? "Anonymous"),
                                    subtitle: Text(review['comment'] ?? ""),
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: List.generate(
                                        5,
                                        (i) => Icon(
                                          i <
                                                  ((review['rating'] as num?) ??
                                                          0)
                                                      .toInt()
                                              ? Icons.star
                                              : Icons.star_border,
                                          color: Colors.amber,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (product == null) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Added to Cart')));
                    CartStorage.addItem(product!, qty: 1);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: const Text("Add to Cart"),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    if (product == null) return;
                    Navigator.pop(context, {'goToCart': true});
                    CartStorage.addItem(product!, qty: 1);
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: const Text("Buy Now"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
