import 'package:flutter/material.dart';
import 'card_detail.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = "All";

  final List<Map<String, String>> donuts = [
    {
      "name": "Strawberry Wheel",
      "price": "15",
      "image": "assets/images/s.png",
      "desc": "Donat lembut rasa stroberi yang manis dan segar!",
      "category": "Strawberry"
    },
    {
      "name": "Chocolate Glaze",
      "price": "20",
      "image": "assets/images/c.png",
      "desc": "Cokelat leleh yang menggoda di setiap gigitan!",
      "category": "Chocolate"
    },
    {
      "name": "Vanilla Sprinkle",
      "price": "18",
      "image": "assets/images/c.png",
      "desc": "Donat klasik dengan topping warna-warni ceria!",
      "category": "Vanilla"
    },
    {
      "name": "Caramel Bliss",
      "price": "22",
      "image": "assets/images/s.png",
      "desc": "Lelehan karamel manis untuk pecinta rasa creamy!",
      "category": "Caramel"
    },
    {
      "name": "Chocolate Dream",
      "price": "25",
      "image": "assets/images/c.png",
      "desc": "Lapisan cokelat tebal di atas donat lembut yang nikmat!",
      "category": "Chocolate"
    },
    {
      "name": "Strawberry Pop",
      "price": "17",
      "image": "assets/images/s.png",
      "desc": "Donat rasa stroberi dengan taburan manis warna-warni!",
      "category": "Strawberry"
    },
    {
      "name": "Vanilla Cloud",
      "price": "19",
      "image": "assets/images/c.png",
      "desc": "Donat vanilla lembut seperti awan dengan topping halus.",
      "category": "Vanilla"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final filteredDonuts = selectedCategory == "All"
        ? donuts
        : donuts.where((d) => d["category"] == selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFB6C1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Sweet Day 🍩",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.search, color: Colors.white),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Promo Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFC1CC), Color(0xFFFFA6C9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade200.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "30% Off Today!",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "Enjoy your sweet donuts now 💕",
                            style: TextStyle(color: Colors.white70, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    Image.asset(
                      'assets/images/product.png',
                      height: 100,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Category Buttons
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryButton("All"),
                    _buildCategoryButton("Chocolate"),
                    _buildCategoryButton("Strawberry"),
                    _buildCategoryButton("Vanilla"),
                    _buildCategoryButton("Caramel"),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Product Grid (scrollable)
              GridView.builder(
                itemCount: filteredDonuts.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: size.width < 600 ? 2 : 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final donut = filteredDonuts[index];
                  return _buildDonutCard(
                    context,
                    donut["name"]!,
                    "\$${donut["price"]!}",
                    donut["image"]!,
                    donut["desc"]!,
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String label) {
    final bool isActive = selectedCategory == label;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: GestureDetector(
        onTap: () => setState(() => selectedCategory = label),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? Colors.pinkAccent : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isActive
                ? [
              BoxShadow(
                color: Colors.pinkAccent.withOpacity(0.4),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ]
                : [],
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.pinkAccent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDonutCard(
      BuildContext context, String name, String price, String image, String desc) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DonutDetailScreen(
              name: name,
              price: double.parse(price.replaceAll("\$", "")),
              image: image,
              description: desc,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.pink.shade100.withOpacity(0.5),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: name,
              child: Image.asset(image, height: 80),
            ),
            const SizedBox(height: 10),
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.pinkAccent,
              ),
            ),
            Text(
              price,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
