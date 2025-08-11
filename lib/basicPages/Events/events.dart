import 'package:flutter/material.dart';
import 'package:hidden_treasures/basicPages/CarRentals/carRentals.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotels.dart';
import 'package:hidden_treasures/basicPages/restaurants.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<EventsScreen> {
  int tabIndex = 0;
  int bottomNavIndex = 0;

  final List<String> tabs = ["Events", "Restaurants", "Hotels", "CarRentals"];
  final List<String> events = [
    "CAIRO FESTIVAL",
    "CAIRO FESTIVAL",
    "CAIRO THEATRE",
    "OPERA",
  ];
  final List<String> dates = [
    "4 NOV 2025",
    "23 MAY 2025",
    "3 MAY 2025",
    "23 AUG 2025",
  ];
  final List<String> prices = [
    " 250 EGP ",
    " 2000 EGP ",
    " 1000 EGP ",
    " 300 EGP ",
  ];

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
              const SizedBox(height: 5),
              Divider(color: Colors.grey.shade300, thickness: 0.9),

              // Tab bar buttons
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
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 180,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: const [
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
                              topRight: Radius.circular(25),
                              bottomRight: Radius.circular(25),
                            ),
                            child: Image.asset(
                              "assets/event${index + 1}.png",
                              width: 200,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 100),
                                child: Row(
                                  children: [
                                    IconButton(
                                      onPressed: () {
                                        Navigator.pushNamed(context, "/nav3");
                                      },
                                      icon: Icon(Icons.bookmark_border),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color: Colors.black,
                                  ),
                                  Text(
                                    events[index],
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(Icons.timer, color: Colors.black),
                                  Text(
                                    dates[index],
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Icon(Icons.credit_card, color: Colors.black),
                                  Text(
                                    prices[index],
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Center(
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    backgroundColor: Colors.deepOrange,
                                  ),
                                  onPressed: () {},
                                  child: Text(
                                    "BuyTicket",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
    );
  }
}
