import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
      body: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage("assets/p1.jpg"),
              radius: 40,
            ),
            title: Text(
              "Mohamed Ayman",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              "mohameda.ayman8@gmail.com",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Divider(color: Colors.black, thickness: 1),
          ),
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text("Favourits"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
          ListTile(
            leading: Icon(Icons.credit_card),
            title: Text("Add New Card"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Divider(color: Colors.black, thickness: 1),
          ),
          ListTile(
            leading: Icon(Icons.language),
            title: Text("Languages"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
          ListTile(
            leading: Icon(Icons.location_on),
            title: Text("Location"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notifications"),
            trailing: IconButton(onPressed: () {}, icon: Icon(Icons.check_box)),
          ),
          ListTile(
            leading: Icon(Icons.light_mode),
            title: Text("Light"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Divider(color: Colors.black, thickness: 1),
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text("Clear History"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
          ListTile(
            leading: Icon(Icons.password),
            title: Text("Change Password"),
            trailing: IconButton(onPressed: () {}, icon: Icon(Icons.check_box)),
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text("Log Out"),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.arrow_forward),
            ),
          ),
        ],
      ),
    );
  }
}
