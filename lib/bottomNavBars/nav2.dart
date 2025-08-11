import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

final List<String> names = ["Driver", "Receptionist", "Driver", "Receptionist"];

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        title: Text("Chats"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 4,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage("assets/p${index + 1}.jpg"),
                    radius: 30,
                  ),
                  title: Text(names[index]),
                  subtitle: Text("Tap to chat"),
                  trailing: IconButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/chatroom');
                    },
                    icon: Icon(Icons.chat),
                    iconSize: 20,
                    color: Colors.deepOrange,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
