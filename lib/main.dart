import 'package:flutter/material.dart';

void main() {
  runApp(const BlinkitApp());
}

/* =======================
        MODEL
======================= */
class Product {
  final String name;
  final double price;
  final String image;
  final String category;

  Product({
    required this.name,
    required this.price,
    required this.image,
    required this.category,
  });
}

/* =======================
        DATA
======================= */
List<Product> products = [
  Product(
    name: "Apple",
    price: 120,
    category: "Fruits",
    image: "https://upload.wikimedia.org/wikipedia/commons/1/15/Red_Apple.jpg",
  ),
  Product(
    name: "Butter",
    price: 90,
    category: "Dairy",
    image: "https://images.unsplash.com/photo-1603596311044-f19158b61f28?w=600",
  ),
  Product(
    name: "Milk",
    price: 60,
    category: "Dairy",
    image: "https://images.unsplash.com/photo-1563636619-e9143da7973b?w=600",
  ),
  Product(
    name: "Bread",
    price: 40,
    category: "Bakery",
    image: "https://images.unsplash.com/photo-1746632331935-d912a7f6a11d?w=600",
  ),
  Product(
    name: "Chips",
    price: 20,
    category: "Snacks",
    image: "https://images.unsplash.com/photo-1621447504864-d8686e12698c?w=600",
  ),
  Product(
    name: "Chocolate",
    price: 80,
    category: "Snacks",
    image: "https://images.unsplash.com/photo-1549007994-cb92caebd54b?w=600",
  ),
];

/* =======================
        COLORS
======================= */
const Color yellow = Color(0xFFFFC107);
const Color orange = Color(0xFFFFA000);

/* =======================
        APP
======================= */
class BlinkitApp extends StatelessWidget {
  const BlinkitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.grey[100]),
      home: const MainScreen(),
    );
  }
}

/* =======================
        MAIN SCREEN
======================= */
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  Map<Product, int> cart = {};

  void add(Product p) {
    setState(() {
      cart[p] = (cart[p] ?? 0) + 1;
    });
  }

  void remove(Product p) {
    setState(() {
      if (cart.containsKey(p)) {
        cart[p] = cart[p]! - 1;
        if (cart[p]! <= 0) cart.remove(p);
      }
    });
  }

  double get total {
    double t = 0;
    cart.forEach((p, q) => t += p.price * q);
    return t + (cart.isNotEmpty ? 30 : 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: index,
        children: [
          HomePage(products: products, add: add),
          SearchPage(products: products),
          CartPage(cart: cart, total: total, add: add, remove: remove),
          const ProfilePage(),
        ],
      ),

      /* =======================
            BOTTOM NAV
      ======================= */
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: orange,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/* =======================
        HOME
======================= */
class HomePage extends StatelessWidget {
  final List<Product> products;
  final Function(Product) add;

  const HomePage({super.key, required this.products, required this.add});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Blinkit 🟡"),
        backgroundColor: yellow,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /* LOCATION */
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.location_on, color: orange),
                  SizedBox(width: 8),
                  Text("Delivering to Home"),
                ],
              ),
            ),

            /* BANNER */
            Container(
              height: 100,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [yellow, orange],
                ),
              ),
              child: const Center(
                child: Text(
                  "⚡ 10 MIN DELIVERY ⚡",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),

            /* CATEGORY */
            SizedBox(
              height: 70,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CategoryBox("Fruits"),
                  CategoryBox("Dairy"),
                  CategoryBox("Snacks"),
                  CategoryBox("Bakery"),
                  CategoryBox("Drinks"),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Products",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            /* GRID (FIXED COMPACT UI) */
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.88,
              ),
              itemBuilder: (c, i) {
                final p = products[i];

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 60,
                          child: Image.network(
                            p.image,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          p.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text("₹${p.price}"),
                        const SizedBox(height: 6),
                        SizedBox(
                          height: 28,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: yellow,
                              padding: EdgeInsets.zero,
                            ),
                            onPressed: () => add(p),
                            child: const Text("Add"),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/* =======================
      CATEGORY BOX
======================= */
class CategoryBox extends StatelessWidget {
  final String title;
  const CategoryBox(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 85,
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

/* =======================
        SEARCH
======================= */
class SearchPage extends StatefulWidget {
  final List<Product> products;

  const SearchPage({super.key, required this.products});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<Product> filtered = [];

  @override
  void initState() {
    filtered = widget.products;
    super.initState();
  }

  void search(String v) {
    setState(() {
      filtered = widget.products
          .where((p) => p.name.toLowerCase().contains(v.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: search,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Search items...",
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (c, i) {
                final p = filtered[i];
                return ListTile(
                  title: Text(p.name),
                  subtitle: Text("₹${p.price}"),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}

/* =======================
        CART
======================= */
class CartPage extends StatelessWidget {
  final Map<Product, int> cart;
  final double total;
  final Function(Product) add;
  final Function(Product) remove;

  const CartPage({
    super.key,
    required this.cart,
    required this.total,
    required this.add,
    required this.remove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: cart.isEmpty
          ? const Center(child: Text("Cart Empty 🛒"))
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: cart.entries.map((e) {
                      return ListTile(
                        title: Text(e.key.name),
                        subtitle: Text("₹${e.key.price}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                                onPressed: () => remove(e.key),
                                icon: const Icon(Icons.remove)),
                            Text("${e.value}"),
                            IconButton(
                                onPressed: () => add(e.key),
                                icon: const Icon(Icons.add)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Text(
                        "Total: ₹$total",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: yellow,
                        ),
                        onPressed: () {},
                        child: const Text("Place Order"),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}

/* =======================
        PROFILE
======================= */
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Profile 👤")),
    );
  }
}
