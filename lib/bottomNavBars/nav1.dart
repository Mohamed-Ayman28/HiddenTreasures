import 'package:flutter/material.dart';
import 'package:hidden_treasures/basicPages/CarRentals/car1_details.dart';
import 'package:hidden_treasures/basicPages/CarRentals/carRentals.dart';
import 'package:hidden_treasures/basicPages/Events/events.dart';
import 'package:hidden_treasures/basicPages/Events/eventsDetails.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotel1.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotels.dart';
import 'package:hidden_treasures/basicPages/restaurantDetails.dart';
import 'package:hidden_treasures/basicPages/restaurants.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int tabIndex = 0;
  int bottomNavIndex = 0;

  final List<String> tabs = ["Events", "Restaurants", "Hotels", "CarRentals"];

  final Map<String, Widget> pages = {
    "Events": EventsScreen(),
    "Restaurants": RestaurantsScreen(),
    "Hotels": HotelsScreen(),
    "CarRentals": CarRentalsScreen(),
  };

  final List<BottomNavigationBarItem> items = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chat"),
    BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
    BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Bookmarks"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];

  void navigateToTabPage(int index) {
    setState(() {
      tabIndex = index;
    });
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

  Widget buildCard(String image, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              "assets/$image",
              height: 160,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12,
              ),
              child: Row(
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
                        children: const [
                          Icon(Icons.search, color: Colors.black54),
                          SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search',
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          Icon(Icons.tune, color: Colors.black87),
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
            ),
            Divider(color: Colors.grey.shade300, thickness: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    const SizedBox(height: 15),

                    // Trending Title
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.deepOrange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          "Trending Now",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 24,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Cards
                    GestureDetector(
                      onTap: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CarDetails()),
                        ),
                      },
                      child: buildCard("car1.png", "Best Car Rentals"),
                    ),

                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HotelBookingScreen(),
                          ),
                        );
                      },
                      child: buildCard("hotel1.png", "Top Rated Hotels"),
                    ),

                    GestureDetector(
                      onTap: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Eventsdetails(),
                          ),
                        ),
                      },
                      child: buildCard("event1.png", "Upcoming Events"),
                    ),

                    GestureDetector(
                      onTap: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Restaurantdetails(),
                          ),
                        ),
                      },
                      child: buildCard(
                        "restaurant1.png",
                        "Popular Restaurants",
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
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
    );
  }
}
