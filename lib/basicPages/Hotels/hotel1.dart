import 'package:flutter/material.dart';
import 'package:hidden_treasures/bottomNavBars/nav1.dart';
import 'package:intl/intl.dart';

class HotelBookingScreen extends StatefulWidget {
  const HotelBookingScreen({super.key});

  @override
  State<HotelBookingScreen> createState() => _HotelBookingScreenState();
}

class _HotelBookingScreenState extends State<HotelBookingScreen> {
  void showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        content: Text(
          "Are You sure do you want to book this",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Homescreen()),
              );
            },
            child: Text("Ok"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  String selectedPackage = "None";
  String selectedRoom = "Single";
  DateTime? checkInDate;
  DateTime? checkOutDate;

  final List<String> packages = [
    "None",
    "Bed & Breakfast",
    "Half Board",
    "All Inclusive",
    "Full Board",
  ];

  final List<String> rooms = ["Single", "Double", "King", "Suit"];

  Future<void> selectDate(BuildContext context, bool isCheckIn) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isCheckIn) {
          checkInDate = picked;
        } else {
          checkOutDate = picked;
        }
      });
    }
  }

  String formatDate(DateTime? date) {
    return date != null ? DateFormat('MM/dd/yyyy').format(date) : "MM/DD/YYYY";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset("assets/hotel1.png"),
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(4, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          "assets/d${index + 1}.jpg",
                          width: 160,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),

              Text(
                "The Nile Ritz-Carlton in Cairo, Egypt, is a luxury 5-star hotel known for its prime central location. The hotel offers stunning views of the Nile, proximity to major cultural attractions, and top-tier service.",
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 20),

              // Packages Section
              Text(
                "Packages",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              Wrap(
                spacing: 10,
                children: packages.map((pkg) {
                  return ChoiceChip(
                    label: Text(pkg),
                    selected: selectedPackage == pkg,
                    onSelected: (_) {
                      setState(() => selectedPackage = pkg);
                    },
                    selectedColor: Colors.deepOrange,
                    labelStyle: TextStyle(
                      color: selectedPackage == pkg
                          ? Colors.white
                          : Colors.deepOrange,
                    ),
                    backgroundColor: Colors.grey.shade200,
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),

              // Room Types
              Text(
                "Room",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              Wrap(
                spacing: 10,
                children: rooms.map((room) {
                  return ChoiceChip(
                    label: Text(room),
                    selected: selectedRoom == room,
                    onSelected: (_) {
                      setState(() => selectedRoom = room);
                    },
                    selectedColor: Colors.deepOrange,
                    labelStyle: TextStyle(
                      color: selectedRoom == room
                          ? Colors.white
                          : Colors.deepOrange,
                    ),
                    backgroundColor: Colors.grey.shade200,
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Text(
                "Check in & out date",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => selectDate(context, true),
                child: buildDateField("Check in", checkInDate),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => selectDate(context, false),
                child: buildDateField("Checkout", checkOutDate),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.deepOrange,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total price: 350\$",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        showSuccessDialog();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text("Checkout now"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDateField(String label, DateTime? date) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today_outlined),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black.withOpacity(0.6),
                  ),
                ),
                Text(
                  formatDate(date),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
