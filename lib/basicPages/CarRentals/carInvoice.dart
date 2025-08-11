import 'package:flutter/material.dart';

class Carinvoice extends StatefulWidget {
  const Carinvoice({super.key});

  @override
  State<Carinvoice> createState() => _CarinvoiceState();
}

class _CarinvoiceState extends State<Carinvoice> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Icon(Icons.check_circle, size: 200, color: Colors.deepOrange),
          SizedBox(height: 20),
          Center(
            child: Text(
              "Booking Confirmed",
              style: TextStyle(fontSize: 35, fontWeight: FontWeight.w600),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "your booking has been Successfuly.\n A confirmation email has been sent to you.",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey,
                ),
              ),
            ),
          ),
          SizedBox(height: 40),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("Booking Details", style: TextStyle(fontSize: 30)),
              Text("April 24,2025 - April 25,2025"),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/nav0');
                },
                child: Text(
                  "Go to Home",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
