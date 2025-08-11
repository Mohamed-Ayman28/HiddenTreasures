import 'package:flutter/material.dart';
import 'package:hidden_treasures/basicPages/CarRentals/carRentals.dart';
import 'package:hidden_treasures/basicPages/Events/events.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotels.dart';

class RestaurantsScreen extends StatefulWidget {
  const RestaurantsScreen({super.key});

  @override
  State<RestaurantsScreen> createState() => _RestaurantsScreenState();
}

class _RestaurantsScreenState extends State<RestaurantsScreen> {
  int tabIndex = 1;
  int bottomNavIndex = 0;

  final List<String> tabs = ["Events", "Restaurants", "Hotels", "CarRentals"];

  final Map<String, Widget> pages = {
    "Events": EventsScreen(),
    "Restaurants": RestaurantsScreen(),
    "Hotels": HotelsScreen(),
    "CarRentals": CarRentalsScreen(),
  };

  final List<String> restaurants = [
    "The Nile Ritz-Carlton, Cairo",
    "Blabn",
    "Spectra, Cairo",
    "Koshary Abou Tarek",
  ];

  final List<String> reviews = ["9.3/10", "8.5/10", "9.0/10", "9.1/10"];

  final List<BottomNavigationBarItem> items = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
    BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
    BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Bookmarks"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];

  void navigateToTabPage(int index) {
    String selectedTab = tabs[index];
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pages[selectedTab]!),
    );
  }

  void navigateToBottomPage(int index) {
    setState(() {
      bottomNavIndex = index;
    });
    Navigator.pushNamed(context, "/nav$index");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Column(
            children: [
              // Top Bar
              Row(
                children: [
                  Image.asset("assets/logo.png", width: 80, height: 40),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.black54),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'search',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          const Icon(Icons.tune, color: Colors.black87),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, "/notifications");
                    },
                    icon: const Icon(Icons.notifications_none, size: 26),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Divider(color: Colors.grey.shade300, thickness: 0.9),

              // Horizontal Tabs
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(tabs.length, (index) {
                    bool isSelected = tabIndex == index;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? Colors.deepOrange
                              : Colors.grey.shade300,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 15,
                          ),
                          elevation: 0,
                        ),
                        onPressed: () => navigateToTabPage(index),
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? Colors.white
                                : Colors.deepOrange,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 190,
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Image
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(20),
                              bottomLeft: Radius.circular(20),
                            ),
                            child: Image.asset(
                              "assets/restaurant${index + 1}.png",
                              width: 200,
                              height: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Info
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Bookmark icon
                                  Align(
                                    alignment: Alignment.topRight,
                                    child: IconButton(
                                      icon: Icon(Icons.bookmark_border),
                                      onPressed: () {
                                        Navigator.pushNamed(context, "/nav3");
                                      },
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  // Restaurant name
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          restaurants[index],
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w900,
                                            fontSize: 15,
                                            color: Colors.black,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  // Rating
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.star,
                                        color: Colors.deepOrange,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        reviews[index],
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const Spacer(),

                                  // Book now button
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.deepOrange,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 18,
                                          vertical: 8,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        // Add booking logic
                                      },
                                      child: const Text(
                                        "book now",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Bottom Navigation
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    items: items,
                    currentIndex: bottomNavIndex,
                    selectedItemColor: Colors.deepOrange,
                    unselectedItemColor: Colors.black,
                    backgroundColor: Colors.grey.shade200,
                    elevation: 0,
                    onTap: (index) => navigateToBottomPage(index),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
