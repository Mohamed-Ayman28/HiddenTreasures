import 'package:flutter/material.dart';
import 'package:hidden_treasures/basicPages/Events/events.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotels.dart';
import 'package:hidden_treasures/basicPages/restaurants.dart';

class CarRentalsScreen extends StatefulWidget {
  const CarRentalsScreen({super.key});

  @override
  State<CarRentalsScreen> createState() => _CarRentalsScreenState();
}

int index = 0;

List<String> prices = [
  "700/DAY EGP",
  "800/DAY EGP",
  "450/DAY EGP",
  "500/DAY EGP",
  "650/DAY EGP",
  "700/DAY EGP",
  "800/DAY EGP",
  "450/DAY EGP",
  "500/DAY EGP",
  "650/DAY EGP",
];

List<String> cities = [
  "Nasr City",
  "Giza",
  "Dokki",
  "New Cairo",
  "Maddi",
  "Sheikh Zayed",
  "Dokki",
  "New Cairo",
  "Nasr City",
  "Alexandira",
];
List<String> cars = [
  "AUDI",
  "BMW",
  "BMW",
  "CITREON",
  "MG",
  "LANCER,SHARK",
  "HUNDAYI",
  "HUNDAYI",
  "HUNDAYI",
  "HUNDAYI",
];

class _CarRentalsScreenState extends State<CarRentalsScreen> {
  int tabIndex = 3;
  int bottomNavIndex = 0;

  final List<String> tabs = ["Events", "Restaurants", "Hotels", "CarRentals"];

  final Map<String, Widget> pages = {
    "Events": EventsScreen(),
    "Restaurants": RestaurantsScreen(),
    "Hotels": HotelsScreen(),
    "CarRentals": CarRentalsScreen(),
  };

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
              const SizedBox(height: 10),

              // Car Cards
              Expanded(
                child: ListView.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 150,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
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
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(25),
                              bottomLeft: Radius.circular(25),
                            ),
                            child: Image.asset(
                              "assets/car${index + 1}.png",
                              width: 160,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12.0,
                                vertical: 10,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        cars[index],
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      Icon(
                                        Icons.bookmark_border,
                                        color: Colors.black54,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.location_on_outlined,
                                        size: 18,
                                        color: Colors.black54,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        cities[index],
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.credit_card,
                                        size: 18,
                                        color: Colors.black54,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        prices[index],
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        "assets/uber.png",
                                        width: 50,
                                        height: 50,
                                      ),
                                      ElevatedButton(
                                        onPressed: () {},
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 5,
                                          ),
                                          backgroundColor: Colors.deepOrange,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              18,
                                            ),
                                          ),
                                        ),
                                        child: const Text(
                                          "View",
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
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

              // Bottom Navigation Bar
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
