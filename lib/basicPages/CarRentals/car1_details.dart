import 'package:flutter/material.dart';

class CarDetails extends StatefulWidget {
  const CarDetails({super.key});

  @override
  State<CarDetails> createState() => _CarDetailsState();
}

class _CarDetailsState extends State<CarDetails> {
  final List<String> details = [" Automatic", "4 Seats", "A/C", "Petrol"];

  void showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        content: Text(
          "Are You sure do you want to book this car",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/carInvoice');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: Center(
          child: Text(
            "Car Details",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
        ),
      ),
      body: ListView(
        children: [
          SizedBox(height: 20),
          Image.asset("assets/car1.png"),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Audi Q7 2025",
              style: TextStyle(
                fontSize: 40,
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Text(
              "700 EGP/DAY",
              style: TextStyle(
                fontSize: 20,
                color: Colors.black26,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: details.map((detail) {
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: Colors.grey[300],
                  ),
                  child: Text(detail),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              "CarDescription",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text(
              "Mohamed Ayman",
              style: TextStyle(color: Colors.red, fontSize: 17),
            ),
            subtitle: Text("01204726601"),
            trailing: Icon(Icons.call, color: Colors.green, size: 20),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "The Audi Q7 2025 is a premium full-size SUV that combines luxury, performance, and technology. Equipped with a powerful engine, spacious interior, and advanced safety features, it’s the perfect choice for long road trips and family outings. Enjoy a smooth ride with automatic transmission, leather seats, dual-zone climate control, and a high-end infotainment system. Whether you're driving in the city or on the highway, the Q7 ensures comfort, style, and reliability.",
              style: TextStyle(fontSize: 15),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              children: List.generate(5, (index) {
                return Icon(Icons.star, size: 25, color: Colors.deepOrange);
              }),
            ),
          ),
          SizedBox(height: 25),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
              ),
              onPressed: () {
                showSuccessDialog();
              },
              child: Text(
                "Book Now",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
