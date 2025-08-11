import 'package:flutter/material.dart';

class Eventsdetails extends StatefulWidget {
  const Eventsdetails({super.key});

  @override
  State<Eventsdetails> createState() => _EventsdetailsState();
}

class _EventsdetailsState extends State<Eventsdetails> {
  void showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        content: Text(
          "Are You sure do you want to book Event",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/eventInvoice');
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
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/events');
          },
        ),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: Text(
          "Event Details",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Expanded(child: Image.asset("assets/event1.png")),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: 10),
              Text(
                "Project Meem",
                style: TextStyle(
                  fontFamily: "CrotahFreeVersionItalic",
                  fontSize: 30,
                ),
              ),
              ListTile(
                leading: Icon(Icons.calendar_month),
                title: Text("23 MAY 2025"),
              ),
              ListTile(
                leading: Icon(Icons.location_on),
                title: Text("Cairo Festival City Mall"),
              ),
              ListTile(
                leading: Icon(Icons.credit_card),
                title: Text("5,000 EGP"),
              ),
              Text(
                "About Event",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Join Marwan Moussa and Marwan Pablo for a once-in-a-lifetime experience at PROJECT MEEM, a groundbreaking live concert set to ignite the stage at Cairo Festival City Mall on May 23, 2025.",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  "🎤 Expect electrifying performances of fan-favorite tracks, exclusive collaborations, and unreleased music from two of Egypt's most influential rap artists.",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 8.0),
                child: Text(
                  "🎫 Limited VIP and General Admission tickets available — don’t miss out on what’s guaranteed to be one of the biggest nights of the year!",
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: () {
                  showSuccessDialog();
                },
                child: Text(
                  "Buy a Ticket Now",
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
