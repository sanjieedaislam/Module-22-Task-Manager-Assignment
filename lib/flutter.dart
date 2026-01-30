import 'package:flutter/material.dart';

void main() {
  runApp(const TravelApp());
}

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();
  String searchText = "";

  final List<Map<String, String>> destinations = [
    {
      "title": "Dubai",
      "image": "https://images.unsplash.com/photo-1512453979798-5ea266f8880c"
    },
    {
      "title": "Bali",
      "image": "https://images.unsplash.com/photo-1501785888041-af3ef285b470"
    },
    {
      "title": "Thailand",
      "image": "https://cbx-prod.b-cdn.net/COLOURBOX8544094.jpg?height=800&quality=70&width=800"
    },
    {
      "title": "Malaysia",
      "image": "https://resources.travellocal.com/location/c055e028-3514-454d-81f0-6d8bcb1d330a_large"
    },
  ];

  final List<Map<String, String>> packages = [
    {
      "title": "Luxury Dubai Experience",
      "duration": "3 nights • 4 days",
      "price": "\$599",
      "image": "https://images.unsplash.com/photo-1512453979798-5ea266f8880c"
    },
    {
      "title": "Bali Adventure Tour",
      "duration": "5 nights • 6 days",
      "price": "\$699",
      "image": "https://images.unsplash.com/photo-1501785888041-af3ef285b470"
    },
    {
      "title": "Thailand City Escape",
      "duration": "6 nights • 7 days",
      "price": "\$799",
      "image": "https://cbx-prod.b-cdn.net/COLOURBOX8544094.jpg?height=800&quality=70&width=800"
    },
    {
      "title": "Malaysia Scenic Escape",
      "duration": "5 nights • 6 days",
      "price": "\$849",
      "image": "https://resources.travellocal.com/location/c055e028-3514-454d-81f0-6d8bcb1d330a_large"
    },
    {
      "title": "London City Explorer",
      "duration": "4 nights • 5 days",
      "price": "\$749",
      "image": "https://images.unsplash.com/photo-1469474968028-56623f02e42e"
    },
    {
      "title": "Turkey Istanbul Tour",
      "duration": "6 nights • 7 days",
      "price": "\$899",
      "image": "https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b"
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(searchFocusNode);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredDestinations = destinations
        .where((d) =>
            d["title"]!.toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Banner + Search
            Stack(
              children: [
                Image.network(
                  "https://images.unsplash.com/photo-1512453979798-5ea266f8880c",
                  height: 260,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                const Positioned(
                  left: 20,
                  bottom: 90,
                  child: Text(
                    "Explore the World",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 25,
                  child: Container(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: searchController,
                      focusNode: searchFocusNode,
                      onChanged: (value) {
                        setState(() {
                          searchText = value;
                        });
                      },
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        icon: Icon(Icons.search),
                        hintText: "Search destination...",
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// 🔹 Top Destinations
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Top Destinations",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredDestinations.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  final item = filteredDestinations[index];
                  return DestinationCard(
                    title: item["title"]!,
                    image: item["image"]!,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 Trending Packages
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Trending Packages",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            ...packages.map((p) => PackageCard(
                  title: p["title"]!,
                  duration: p["duration"]!,
                  price: p["price"]!,
                  image: p["image"]!,
                )),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Destination Card
class DestinationCard extends StatelessWidget {
  final String title;
  final String image;

  const DestinationCard({
    super.key,
    required this.title,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          Image.network(
            image,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            left: 10,
            bottom: 10,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔹 Package Card
class PackageCard extends StatelessWidget {
  final String title;
  final String duration;
  final String price;
  final String image;

  const PackageCard({
    super.key,
    required this.title,
    required this.duration,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    duration,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    price,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Book Now"),
            ),
          ],
        ),
      ),
    );
  }
}