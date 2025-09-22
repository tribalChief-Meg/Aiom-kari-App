import 'package:flutter/material.dart';
import 'burgermenu.dart'; // Import Burger Menu Screen
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'; // Import for dots indicator
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';


class HomeScreen extends StatefulWidget {
  
  final int initialIndex; // ✅ Initial index for the home screen
  const HomeScreen({super.key, this.initialIndex = 0});
  
  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  //int _selectedIndex = 0; // Default to Home Page
  late int _selectedIndex; // ✅ Track the selected bottom navigation index
  int _currentIndex = 0; // ✅ Track the active carousel slide
  List<dynamic> topProducts = []; // ✅ Holds fetched product data
  Set<String> favouriteProductIds = {};

  // String? authToken;



  final List<String> _products = [
    'Product One',
    'Product Two',
    'Product Three',
    'Product Four',
    'Product Five',
    'Product Six',
    'Product Seven',
  ];

  final List<String> _categories = [
    'Category One',
    'Category Two',
    'Category Three',
    'Category Four',
    'Category Five',
    'Category Six',
    'Category Seven',
  ];

  final List<Map<String, String>> _carouselItems = [
    {
      'image': 'lib/assets/images/img1.jpg',
      'text': "Handcrafted Treasures from Meghalaya"
    },
    {
      'image': 'lib/assets/images/img2.jpg',
      'text': "Authenticity from the heart of Meghalaya"
    },
    {
      'image': 'lib/assets/images/img3.jpg',
      'text': "Tradition meets craftsmanship"
    },
    {
      'image': 'lib/assets/images/img4.jpg',
      'text': "Meghalaya's Finest artisans at your doorstep"
    },
    {
      'image': 'lib/assets/images/img5.jpg',
      'text': "Artistry Born in Meghalaya"
    },
    {
      'image': 'lib/assets/images/img6.jpg',
      'text': "Pure Craftsmanship from Meghalaya"
    },
    {
      'image': 'lib/assets/images/img7.jpg',
      'text': "Experience Meghalaya's handcrafted excellence"
    },
    {
      'image': 'lib/assets/images/img8.jpg',
      'text': "Cultural Heritage in Every Piece"
    },
    {
      'image': 'lib/assets/images/img9.jpg',
      'text': "Meghalaya's artistry in every piece"
    },
    {
      'image': 'lib/assets/images/img10.jpg',
      'text': "Handmade Wonders from Meghalaya"
    },
  ];

  final Map<String, bool> _selectedProducts = {};
  final Map<String, bool> _selectedCategories = {};
  String _priceFilterOption = '';
  final TextEditingController _minPriceController = TextEditingController();  
  final TextEditingController _maxPriceController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _selectedIndex = widget.initialIndex; // ✅ Set initial index from widget
    //_currentIndex = 0; // ✅ Reset current index for carousel
    fetchTopProducts(); // ✅ Call the function to load product data
    //loadToken(); // ✅ Load token once at start
    syncFavouritesFromServer(); // 



    for (var product in _products) {
      _selectedProducts[product] = false;
    }
    for (var category in _categories) {
      _selectedCategories[category] = false;  
    }
  } 

//   Future<void> loadToken() async {
//   final prefs = await SharedPreferences.getInstance();
//   setState(() {
//     authToken = prefs.getString('token');
//   });
// }


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> fetchTopProducts() async {
    try {
      final response =
          await http.get(Uri.parse('http://10.0.2.2:5001/api/products'));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data.containsKey("products")) {
          // ✅ Ensure we extract the list
          setState(() {
            topProducts = data["products"]; // ✅ Extracting the products list
          });
        } else {
          throw Exception("Invalid response format");
        }

        debugPrint("✅ Fetched ${topProducts.length} products.");
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      debugPrint('❌ Error fetching products: $e');
    }
  }

  Future<String?> getToken() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('token');
  }



//   Future<void> addToFavourites(String productId) async {
//   final prefs = await SharedPreferences.getInstance();
//   final token = prefs.getString('token');

//   if (token == null || token.isEmpty) {
//   if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please log in to add to favourites'),
//           duration: Duration(seconds: 2),
//         ),
//       );
//     return; // 🛑 Don't proceed
//   }

//   try {
//     final response = await http.post(
//       Uri.parse('http://10.0.2.2:5001/api/users/favourites/add'),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $token',
//       },
//       body: jsonEncode({'productId': productId}),
//     );

//     if (response.statusCode == 200) {
//       debugPrint("✅ Product added to favourites.");
//     } else {
//       debugPrint("❌ Failed to add to favourites: ${response.body}");
//     }
//   } catch (e) {
//     debugPrint('❌ Error adding to favourites: $e');
//   }
// }

// Future<void> addToFavourites(String productId) async {
//   // final token = await getToken();
//   // final token = authToken;


//   if (token == null || token.isEmpty) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Please log in to add to favourites'),
//         duration: Duration(seconds: 2),
//       ),
//     );
//     return;
//   }

//   try {
//     final response = await http.post(
//       Uri.parse('http://10.0.2.2:5001/api/users/favourites/add'),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $token',
//       },
//       body: jsonEncode({'productId': productId}),
//     );

//     if (!mounted) return;

//     if (response.statusCode == 200) {
//       setState(() {
//         favouriteProductIds.add(productId);
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Added to favourites'),
//           duration: Duration(seconds: 2),
//         ),
//       );
//     } else {
//       debugPrint("❌ Failed to add to favourites: ${response.body}");
//     }
//   } catch (e) {
//     debugPrint('❌ Error adding to favourites: $e');
//   }
// }

Future<void> addToFavourites(String productId) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  if (token == null || token.isEmpty) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please log in to add to favourites'),
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  try {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:5001/api/users/favourites/add'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'productId': productId}),
    );

    if (!mounted) return;

    if (response.statusCode == 200) {
      setState(() {
        favouriteProductIds.add(productId);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Added to favourites'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      debugPrint("❌ Failed to add to favourites: ${response.body}");
    }
  } catch (e) {
    debugPrint('❌ Error adding to favourites: $e');
  }
}



//   Future<void> removeFromFavourites(String productId) async {
//   final prefs = await SharedPreferences.getInstance();
//   final token = prefs.getString('token');

//   if (token == null || token.isEmpty) {
//      if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please log in to remove from favourites'),
//           duration: Duration(seconds: 2),
//         ),
//       );
//     return;
//   }

//   try {
//     final response = await http.post(
//       Uri.parse('http://10.0.2.2:5001/api/users/favourites/remove'),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $token',
//       },
//       body: jsonEncode({'productId': productId}),
//     );

//     if (response.statusCode == 200) {
//       debugPrint("✅ Product removed from favourites.");
//     } else {
//       debugPrint("❌ Failed to remove: ${response.body}");
//     }
//   } catch (e) {
//     debugPrint('❌ Error removing from favourites: $e');
//   }
// }

// Future<void> removeFromFavourites(String productId) async {
//   // final token = await getToken();
//     // final token = authToken;


//   if (token == null || token.isEmpty) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Please log in to remove from favourites'),
//         duration: Duration(seconds: 2),
//       ),
//     );
//     return;
//   }

//   try {
//     final response = await http.post(
//       Uri.parse('http://10.0.2.2:5001/api/users/favourites/remove'),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer $token', 
//       },
//       body: jsonEncode({'productId': productId}),
//     );

//     if (!mounted) return;

//     if (response.statusCode == 200) {
//       setState(() {
//         favouriteProductIds.remove(productId);
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Removed from favourites'),
//           duration: Duration(seconds: 2),
//         ),
//       );
//     } else {
//       debugPrint("❌ Failed to remove from favourites: ${response.body}");
//     }
//   } catch (e) {
//     debugPrint('❌ Error removing from favourites: $e');
//   }
// }

Future<void> removeFromFavourites(String productId) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  if (token == null || token.isEmpty) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please log in to remove from favourites'),
        duration: Duration(seconds: 2),
      ),
    );
    return;
  }

  try {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:5001/api/users/favourites/remove'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'productId': productId}),
    );

    if (!mounted) return;

    if (response.statusCode == 200) {
      setState(() {
        favouriteProductIds.remove(productId);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Removed from favourites'),
          duration: Duration(seconds: 2),
        ),
      );
    } else {
      debugPrint("❌ Failed to remove from favourites: ${response.body}");
    }
  } catch (e) {
    debugPrint('❌ Error removing from favourites: $e');
  }
}


Future<void> syncFavouritesFromServer() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');
  if (token == null || token.isEmpty) {
    debugPrint('ℹ️ syncFavourites: no token, skip');
    return;
  }

  Future<http.Response?> tryGet(String path) async {
    try {
      final resp = await http.get(
        Uri.parse('http://10.0.2.2:5001$path'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      if (resp.statusCode == 200) return resp;
      debugPrint('ℹ️ GET $path -> ${resp.statusCode} ${resp.body}');
      return null;
    } catch (e) {
      debugPrint('❌ GET $path error: $e');
      return null;
    }
  }

  // Try common endpoints
  http.Response? resp =
      await tryGet('/api/users/favourites') ?? await tryGet('/api/users/favourites/list');

  if (resp == null) {
    debugPrint('❌ syncFavourites: no successful response');
    return;
  }

  try {
    final dynamic data = jsonDecode(resp.body);

    // Accept various shapes:
    // 1) { favourites: ["id1","id2"] }
    // 2) { favourites: [{ "_id": "id1" }, ...] }
    // 3) ["id1","id2"]
    // 4) { user: { favourites: [...] } }
    List favsRaw;

    if (data is List) {
      favsRaw = data;
    } else if (data is Map && data['user'] is Map && (data['user']['favourites'] is List)) {
      favsRaw = data['user']['favourites'] as List;
    } else if (data is Map && data['favourites'] is List) {
      favsRaw = data['favourites'] as List;
    } else {
      debugPrint('❓ syncFavourites: unexpected shape ${data.runtimeType}');
      favsRaw = const [];
    }

    final ids = <String>{};
    for (final item in favsRaw) {
      if (item is String) {
        ids.add(item);
      } else if (item is Map && item['_id'] is String) {
        ids.add(item['_id'] as String);
      } else if (item is Map && item['id'] is String) {
        ids.add(item['id'] as String);
      }
    }

    if (!mounted) return;
    setState(() {
      favouriteProductIds = ids; // ✅ now UI knows real server state
    });

    debugPrint('✅ syncFavourites: loaded ${ids.length} ids');
  } catch (e) {
    debugPrint('❌ syncFavourites decode error: $e');
  }
}

  

  @override
  Widget build(BuildContext context) {

    final List<dynamic> favouriteProducts = topProducts
    .where((product) => favouriteProductIds.contains(product['_id']))
    .toList();


    return Scaffold(
      backgroundColor: Colors.white,
      endDrawer: const Burgermenu(),
      body: Column(
        children: [
          Container(
            color: const Color(0xFFC9453E),
            padding:
                const EdgeInsets.only(top: 55, left: 16, right: 16, bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'AK',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'DancingScript',
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(25),
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search...',
                              hintStyle: const TextStyle(color: Colors.black45),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(Icons.search,
                                  color: Colors.black54),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Builder(
                        builder: (context) {
                          return Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withAlpha(50),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.menu,
                                  color: Colors.white, size: 26),
                              onPressed: () {
                                Scaffold.of(context).openEndDrawer();
                              },
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: _selectedIndex == 0
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        CarouselSlider(
                          options: CarouselOptions(
                            height: 220,
                            autoPlay: true,
                            autoPlayInterval: const Duration(seconds: 4),
                            enlargeCenterPage: false,
                            viewportFraction: 1.0,
                            onPageChanged: (index, reason) {
                              setState(() {
                                _currentIndex = index;
                              });
                            },
                          ),
                          items: _carouselItems.map((item) {
                            return Builder(
                              builder: (BuildContext context) {
                                return Stack(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8.5),
                                        child: Image.asset(
                                          item['image']!,
                                          fit: BoxFit.cover,
                                          width: double.infinity,
                                          height: 220,
                                        ),
                                      ),
                                    ),

                                    // 🔳 Bottom Gradient Overlay
                                    Positioned(
                                      bottom: 0,
                                      left: 0,
                                      right: 0,
                                      child: Container(
                                        height: 50,
                                        decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.only(
                                            bottomLeft: Radius.circular(20),
                                            bottomRight: Radius.circular(20),
                                          ),
                                          gradient: const LinearGradient(
                                            begin: Alignment.bottomCenter,
                                            end: Alignment.topCenter,
                                            colors: [
                                              Color(0xB3000000), // 70% black
                                              Color(0x33000000), // 20% black
                                              Colors.transparent,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    // 📝 Text Overlay  
                                    Positioned(
                                      bottom: 30,
                                      left: 10,
                                      right: 10,
                                      child: Text(
                                        item['text']!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Raleway',
                                          shadows: [
                                            Shadow(
                                              color: Color(0x88000000),
                                              blurRadius: 5,
                                              offset: Offset(2, 2),
                                            ),
                                          ],
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),

                                    // 🔵 Dot Indicator
                                    Positioned(
                                      bottom: 10,
                                      left: 0,
                                      right: 0,
                                      child: Center(
                                        child: AnimatedSmoothIndicator(
                                          activeIndex: _currentIndex,
                                          count: _carouselItems.length,
                                          effect: const ExpandingDotsEffect(
                                            dotWidth: 8,
                                            dotHeight: 8,
                                            activeDotColor: Color.fromARGB(
                                                255, 253, 135, 135),
                                            dotColor: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          }).toList(),
                        ),
                        _buildTopSelection(),
                        _buildRecommendedProducts(),
                        _buildSuggestedProducts(),
                      ],
                    ),
                  )
                : _selectedIndex == 1
                    ? _buildShopPage()
                   : _selectedIndex == 2
    ? Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Text(
              '❤️ Your Favourites',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),

          if (favouriteProducts.isNotEmpty)
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: favouriteProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) {
                  final product = favouriteProducts[index];
                  return _buildProductCard(product, 'favourites');
                },
              ),
            )
          else
            const Expanded(
              child: Center(
                child: Text(
                  'Favourites',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ),
            ),
        ],
      )
    : _selectedIndex == 3
        ? const Center(child: Text("Cart Page"))
        : Container()

          ),
        ],
      ),

      //app card & display

      floatingActionButton:
          _selectedIndex == 1 // Show filter button only on Shop page/
              ? FloatingActionButton(
                  onPressed: _showFilterOptions,
                  backgroundColor: const Color(0xFFC9453E),
                  child: const Icon(Icons.filter_list, color: Colors.white),
                )
              : null,

          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            selectedItemColor: const Color(0xFFC9453E),
            unselectedItemColor: Colors.grey,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            onTap: _onItemTapped,
            type: BottomNavigationBarType
                .fixed, // ✅ This disables shifting/movement animation
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.home,
                    size: 24,
                  ),
                  label: 'Home'),
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.storefront,
                    size: 24,
                  ),
                  label: 'Shop'),
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.favorite,
                    size: 24,
                  ),
                  label: 'Favourites'),
              BottomNavigationBarItem(
                  icon: Icon(
                    Icons.shopping_cart,
                    size: 24,
                  ),
                  label: 'Cart'),
            ],
          ),
    );
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return _buildFilterOptions();
      },
    );
  }

  Widget _buildFilterOptions() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Filter',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildFilterOption('By Categories', isCategoryFilter: true),
          _buildFilterOption('By Brand', isBrandFilter: true),
          _buildFilterOption('By Price', isPriceFilter: true),
        ],
      ),
    );
  }

  Widget _buildFilterOption(String title,
      {bool isBrandFilter = false,
      bool isCategoryFilter = false,
      bool isPriceFilter = false}) {
    return ListTile(
      leading: const Icon(Icons.filter_list, color: Color(0xFFC9453E)),
      title: Text(title, style: const TextStyle(fontSize: 18)),
      onTap: () {
        Navigator.pop(context);
        if (isBrandFilter) {
          _showOptions(
              title: 'Products By Brand',
              items: _products,
              selectedItems: _selectedProducts);
        } else if (isCategoryFilter) {
          _showOptions(
              title: 'Products By Categories',
              items: _categories,
              selectedItems: _selectedCategories);
        } else if (isPriceFilter) {
          _showPriceFilter();
        }
      },
    );
  }

  void _showOptions({
    required String title,
    required List<String> items,
    required Map<String, bool> selectedItems,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Color(0xFFC9453E)),
                        onPressed: () {
                          Navigator.pop(context);
                          _showFilterOptions();
                        },
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return CheckboxListTile(
                          title: Text(item),
                          value: selectedItems[item],
                          activeColor: const Color(0xFFC9453E),
                          onChanged: (bool? value) {
                            setState(() {
                              selectedItems[item] = value!;
                            });
                          },
                        );
                      },
                    ),
                  ),
                  if (selectedItems.containsValue(true)) ...[
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              for (var key in selectedItems.keys) {
                                selectedItems[key] = false;
                              }
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Clear',
                              style: TextStyle(color: Colors.white)),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Filters applied successfully!',
                                    style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.black,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC9453E),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Filter',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showPriceFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Container(
              padding: const EdgeInsets.all(20),
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.5,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Color(0xFFC9453E)),
                        onPressed: () {
                          Navigator.pop(context);
                          _showFilterOptions();
                        },
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Filter By Price',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // ListView(
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   children: [
                  //     RadioListTile<String>(
                  //       title: const Text('Low to High'),
                  //       value: 'low_to_high',
                  //       groupValue: _priceFilterOption,
                  //       activeColor: const Color(0xFFC9453E),
                  //       onChanged: (String? value) {
                  //         setState(() {
                  //           _priceFilterOption = value!;
                  //         });
                  //       },
                  //     ),
                  //     RadioListTile<String>(
                  //       title: const Text('High to Low'),
                  //       value: 'high_to_low',
                  //       groupValue: _priceFilterOption,
                  //       activeColor: const Color(0xFFC9453E),
                  //       onChanged: (String? value) {
                  //         setState(() {
                  //           _priceFilterOption = value!;
                  //         });
                  //       },
                  //     ),
                  //     RadioListTile<String>(
                  //       title: const Text('Custom Range'),
                  //       value: 'custom_range',
                  //       groupValue: _priceFilterOption,
                  //       activeColor: const Color(0xFFC9453E),
                  //       onChanged: (String? value) {
                  //         setState(() {
                  //           _priceFilterOption = value!;
                  //         });
                  //       },
                  //     ),
                  //     if (_priceFilterOption == 'custom_range') ...[
                  //       const SizedBox(height: 20),
                  //       Row(
                  //         children: [
                  //           Expanded(
                  //             child: TextField(
                  //               controller: _minPriceController,
                  //               keyboardType: TextInputType.number,
                  //               decoration: const InputDecoration(
                  //                 prefixIcon: Icon(Icons.currency_rupee),
                  //                 hintText: 'Min Price',
                  //                 border: OutlineInputBorder(),
                  //               ),
                  //             ),
                  //           ),
                  //           const SizedBox(width: 10),
                  //           Expanded(
                  //             child: TextField(
                  //               controller: _maxPriceController,
                  //               keyboardType: TextInputType.number,
                  //               decoration: const InputDecoration(
                  //                 prefixIcon: Icon(Icons.currency_rupee),
                  //                 hintText: 'Max Price',
                  //                 border: OutlineInputBorder(),
                  //               ),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ],
                  //   ],
                  // ),

                  RadioGroup<String>(
                        groupValue: _priceFilterOption,
                        onChanged: (String? value) {
                          setState(() {
                            _priceFilterOption = value!;
                          });
                        },
                        child: ListView(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            RadioListTile<String>(
                              title: const Text('Low to High'),
                              value: 'low_to_high',
                              // activeColor still works
                              activeColor: const Color(0xFFC9453E),
                            ),
                            RadioListTile<String>(
                              title: const Text('High to Low'),
                              value: 'high_to_low',
                              activeColor: const Color(0xFFC9453E),
                            ),
                            RadioListTile<String>(
                              title: const Text('Custom Range'),
                              value: 'custom_range',
                              activeColor: const Color(0xFFC9453E),
                            ),
                            if (_priceFilterOption == 'custom_range') ...[
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _minPriceController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        prefixIcon: Icon(Icons.currency_rupee),
                                        hintText: 'Min Price',
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: _maxPriceController,
                                      keyboardType: TextInputType.number,
                                      decoration: const InputDecoration(
                                        prefixIcon: Icon(Icons.currency_rupee),
                                        hintText: 'Max Price',
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),



                  if (_priceFilterOption.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _priceFilterOption = '';
                              _minPriceController.clear();
                              _maxPriceController.clear();
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Clear',
                              style: TextStyle(color: Colors.white)),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Price filter applied successfully!',
                                    style: TextStyle(color: Colors.white)),
                                backgroundColor: Colors.black,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC9453E),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('Filter',
                              style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTopSelection() {
    return _buildProductSection("Top Selection", topProducts);
  }

  Widget _buildRecommendedProducts() {
    return _buildProductSection("Recommended Products", topProducts);
  }

  Widget _buildSuggestedProducts() {
    return _buildProductSection("Suggested Products", topProducts);
  }

  Widget _buildShopPage() {
    return topProducts.isEmpty
        ? const Center(child: Text("No products found."))
        : GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: topProducts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.68,
            ),
            // itemBuilder: (context, index) {
            //   final product = topProducts[index];
            //   final discountedPrice = product['actualPrice'] *
            //       (1 - product['discountPercentage'] / 100);

            //   return InkWell(
            //     // onTap: () {
            //     //   // Navigator.pushNamed(context, '/mainproduct',
            //     //   //     arguments: product['_id']);
            //     //       Navigator.pushNamed(
            //     //       context,
            //     //       '/product',
            //     //       arguments: {
            //     //         'productId': product['_id'],
            //     //         'source': 'shop',
            //     //       },
            //     //     );

            //     // },

            //     onTap: () async {
            //         final result = await Navigator.pushNamed(
            //           context,
            //           '/product',
            //           arguments: {
            //             'productId': product['_id'],
            //             'source': 'shop',
            //           },
            //         );

            //         if (!context.mounted) return;

            //         if (result is Map && result['source'] == 'shop') {
            //           // setState(() {});                  // e.g., re-run filter/search
            //           // _tabController.index = shopIndex; // ensure Shop tab stays selected
            //         }
            //       },


            //     borderRadius: BorderRadius.circular(16),
            //     child: Ink(
            //       decoration: BoxDecoration(
            //         borderRadius: BorderRadius.circular(16),
            //         color: Colors.white,
            //         boxShadow: const [
            //           BoxShadow(
            //             color: Colors.black26,
            //             blurRadius: 8,
            //             offset: Offset(0, 4),
            //           ),
            //         ],
            //       ),
            //       child: Column(
            //         crossAxisAlignment: CrossAxisAlignment.start,
            //         children: [
            //           Stack(
            //             children: [
            //               // 🖼️ Product Image
            //               ClipRRect(
            //                 borderRadius: const BorderRadius.vertical(
            //                     top: Radius.circular(16)),
            //                 child: Image.network(
            //                   'http://10.0.2.2:5001${product['images'][0]}',
            //                   height: 140,
            //                   width: double.infinity,
            //                   fit: BoxFit.cover,
            //                 ),
            //               ),


            //             ],
            //           ),                    

            //           // 📛 Product Name
            //           Padding(
            //             padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
            //             child: Text(
            //               product['name'],
            //               style: const TextStyle(
            //                 fontWeight: FontWeight.w600,
            //                 fontSize: 16,
            //               ),
            //               maxLines: 1,
            //               overflow: TextOverflow.ellipsis,
            //             ),
            //           ),

            //           // 💵 Pricing
            //           Padding(
            //             padding: const EdgeInsets.symmetric(horizontal: 10),
            //             child: Row(
            //               children: [
            //                 Text(
            //                   "₹${discountedPrice.toStringAsFixed(2)}",
            //                   style: const TextStyle(
            //                     fontWeight: FontWeight.bold,
            //                     fontSize: 16,
            //                     color: Colors.green,
            //                   ),
            //                 ),
            //                 const SizedBox(width: 6),
            //                 Text(
            //                   "₹${product['actualPrice'].toStringAsFixed(2)}",
            //                   style: const TextStyle(
            //                     fontSize: 14,
            //                     color: Colors.grey,
            //                     decoration: TextDecoration.lineThrough,
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           ),

              


            //           Padding(
            //             padding: const EdgeInsets.only(left: 10, right: 10, top: 40),
            //               child: Row(
            //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //                 crossAxisAlignment: CrossAxisAlignment.center,
            //                 children: [
            //                   // ⬅️ Discount Label
            //                   Container(
            //                     padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            //                     decoration: BoxDecoration(
            //                       color: const Color(0xFFFFEBEE),
            //                       borderRadius: BorderRadius.circular(12),
            //                     ),
            //                     child: Text(
            //                       "${product['discountPercentage']}% OFF",
            //                       style: const TextStyle(
            //                         fontSize: 13,
            //                         fontWeight: FontWeight.w600,
            //                         color: Colors.red,
            //                       ),
            //                     ),
            //                   ),

            //       // ❤️ Favorite Icon — slightly smaller & leaner
            //       Container(
            //         width: 28, // reduced size
            //         height: 28,
            //         decoration: const BoxDecoration(
            //           color: Colors.white,
            //           shape: BoxShape.circle,
            //           boxShadow: [
            //             BoxShadow(
            //               color: Colors.black12,
            //               blurRadius: 4,
            //             )
            //           ],
            //         ),

            //         child: IconButton(
            //               icon: Icon(
            //                 favouriteProductIds.contains(product['_id'])
            //                     ? Icons.favorite
            //                     : Icons.favorite_border,
            //                 color: Colors.red,
            //                 size: 25,
            //               ),
            //               padding: EdgeInsets.zero,


            //               // onPressed: () async {
            //               //     final productId = product['_id'];

            //               //     if (!favouriteProductIds.contains(productId)) {
            //               //       await addToFavourites(productId);

            //               //       if (!context.mounted) return; // ✅ Safe check for using context

            //               //       setState(() {
            //               //         favouriteProductIds.add(productId);
            //               //       });

            //               //       ScaffoldMessenger.of(context).showSnackBar(
            //               //         const SnackBar(
            //               //           content: Text('Added to favourites'),
            //               //           duration: Duration(seconds: 2),
            //               //         ),
            //               //       );
            //               //     }
            //               // },

            //               onPressed: () async {
            //                       final productId = product['_id'];

            //                       if (favouriteProductIds.contains(productId)) {

            //                         await removeFromFavourites(productId);

            //                       } else {
                                    
            //                         await addToFavourites(productId);

            //                        }
                                   
            //                     }  

            //             ),

            //       ),
            //     ],
            //     ),
            //     ),
            //         ],
            //       ),
            //     ),
            //   );
            // },

            itemBuilder: (context, index) {
              final product = topProducts[index];
              return _buildProductCard(product, 'shop');
            },

          );
  }

  Widget _buildProductSection(String title, List<dynamic> products) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 8,  
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title & "Show All" Button
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'DancingScript',
                  ),
                ),
                ElevatedButton(
                  onPressed: () => _onItemTapped(1),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side:
                          const BorderSide(color: Color(0xFFC9453E), width: 2),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    elevation: 2,
                  ),
                  child: const Text(
                    "Show All",
                    style: TextStyle(
                      color: Color(0xFFC9453E),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Horizontally Scrollable Product Cards
          SizedBox(
            height: 420,
            child: products.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text("No products found.",
                          style: TextStyle(color: Colors.grey)),
                    ),
                  )
                : PageView.builder(
                    scrollDirection: Axis.horizontal,
                    padEnds: false,
                    controller: PageController(viewportFraction: 0.9),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      double discountedPrice = product['actualPrice'] *
                          (1 - product['discountPercentage'] / 100);

                      return GestureDetector(
                        // onTap: () {
                        //   // Navigator.pushNamed(
                        //   //   context,
                        //   //   '/product',
                        //   //   arguments:
                        //   //       product['_id'], // ✅ Navigate to product page
                        //   // );

                        //   Navigator.pushNamed(
                        //       context,
                        //       '/product',
                        //       arguments: {
                        //         'productId': product['_id'],
                        //         'source': 'home',
                        //       },
                        //     );
                                                    
                        // },

                        onTap: () async {
                          final result = await Navigator.pushNamed(
                            context,
                            '/product',
                            arguments: {
                              'productId': product['_id'],
                              'source': 'home',
                            },
                          );

                          if (!context.mounted) return;

                          // Optional: do something after returning from details
                          if (result is Map && result['source'] == 'home') {
                            // setState(() {});                   // trigger a rebuild (e.g., refresh Home list)
                            // _homeScrollController.animateTo(0, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
                            // _tabController.index = homeIndex;  // if you’re using TabBar/BottomNav/PageView for sections
                          }
                        },


                        
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(30),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Stack(
                            children: [
                              // Product Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: Image.network(
                                  'http://10.0.2.2:5001${product['images'][0]}',   
                                  height: 420,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),

                              // Dark Gradient Overlay
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    gradient: const LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Color(0xB3000000),
                                        Color(0x00000000),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              // Product Details
                              Positioned(
                                bottom: 20,
                                left: 16,
                                right: 16,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Product Name
                                    Text(
                                      product['name'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        shadows: [
                                          Shadow(
                                            color: Color(0x55000000),
                                            blurRadius: 5,
                                            offset: Offset(1, 1),
                                          ),
                                        ],
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),

                                    const SizedBox(height: 6),

                                    // Price Details
                                    Row(
                                      children: [
                                        Text(
                                          "₹${discountedPrice.toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green,
                                            fontSize: 16,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          "₹${product['actualPrice'].toStringAsFixed(2)}",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                            fontSize: 14,
                                            decoration:
                                                TextDecoration.lineThrough,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          "${product['discountPercentage']}% off",
                                          style: const TextStyle(
                                            color: Colors.red,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product, String source) {
  final List images = (product['images'] as List?) ?? const [];
  final num price = (product['actualPrice'] as num?) ?? 0;
  final num disc  = (product['discountPercentage'] as num?) ?? 0;
  final double finalPrice = (price * (1 - disc / 100)).toDouble();
  final String name = product['name']?.toString() ?? '';

  return InkWell(
    onTap: () async {
      final result = await Navigator.pushNamed(
        context,
        '/product',
        arguments: {
          'productId': product['_id'],
          'source': source, // 'shop' or 'favourites'
        },
      );

      if (!context.mounted) return;
      if (result is Map && result['source'] == source) {
        // Optional: do something on return
        // setState(() {});
      }
    },
    borderRadius: BorderRadius.circular(16),
    child: Ink(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼️ Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: images.isNotEmpty
                ? Image.network(
                    'http://10.0.2.2:5001${images[0]}',
                    height: 140,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, _, __) => const SizedBox(
                      height: 140,
                      child: Center(child: Icon(Icons.broken_image)),
                    ),
                  )
                : const SizedBox(
                    height: 140,
                    child: Center(child: Text('No image')),
                  ),
          ),

          // 📛 Name
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          // 💰 Price
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                Text(
                  "₹${finalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  "₹${price.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
          ),

          // ❤️ + Discount
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, top: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 🔻 Discount
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${disc.toString()}% OFF",
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
                ),

                // ❤️ Favourite button
                Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
                  ),
                  child: IconButton(
                    icon: Icon(
                      favouriteProductIds.contains(product['_id'])
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.red,
                      size: 25,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () async {
                      final productId = product['_id'];
                      if (favouriteProductIds.contains(productId)) {
                        await removeFromFavourites(productId);
                      } else {
                        await addToFavourites(productId);
                      }
                    },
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


}
