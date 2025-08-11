import 'package:flutter/material.dart';
import 'package:hidden_treasures/basicPages/CarRentals/car1_details.dart';
import 'package:hidden_treasures/basicPages/CarRentals/carInvoice.dart';
import 'package:hidden_treasures/basicPages/CarRentals/carRentals.dart';
import 'package:hidden_treasures/basicPages/Events/event_invoice.dart';
import 'package:hidden_treasures/basicPages/Events/events.dart';
import 'package:hidden_treasures/basicPages/Events/eventsDetails.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotel1.dart';
import 'package:hidden_treasures/basicPages/Hotels/hotels.dart';
import 'package:hidden_treasures/basicPages/restaurants.dart';
import 'package:hidden_treasures/bookmark.dart';
import 'package:hidden_treasures/bottomNavBars/chatroom.dart';
import 'package:hidden_treasures/bottomNavBars/nav1.dart';
import 'package:hidden_treasures/bottomNavBars/nav2.dart';
import 'package:hidden_treasures/bottomNavBars/nav3.dart';
import 'package:hidden_treasures/bottomNavBars/nav5.dart';
import 'package:hidden_treasures/forgotPassword/emailSend.dart';
import 'package:hidden_treasures/forgotPassword/resetPassword.dart';
import 'package:hidden_treasures/forgotPassword/verficationScreen.dart';
import 'package:hidden_treasures/loginPage.dart';
import 'package:hidden_treasures/notifications.dart';
import 'package:hidden_treasures/signupPage.dart';
import 'package:hidden_treasures/splash_screen.dart';
import 'package:hidden_treasures/welcomeScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/emailSend': (context) => const EmailSendScreen(),
        '/verification': (context) => const Verficationscreen(),
        '/resetPassword': (context) => const ResetPassword(),
        '/hotels': (context) => const HotelsScreen(),
        '/carRentals': (context) => const CarRentalsScreen(),
        '/events': (context) => const EventsScreen(),
        '/restaurants': (context) => const RestaurantsScreen(),
        '/nav0': (context) => Homescreen(),
        '/nav1': (context) => ChatScreen(),
        '/nav2': (context) => MapScreen(),
        '/nav3': (context) => BookmarkScreen(),
        '/nav4': (context) => ProfileScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/chatroom': (context) => const ChatRoom(),
        '/hotel1': (context) => const HotelBookingScreen(),
        '/carDetails': (context) => const CarDetails(),
        '/carInvoice': (context) => const Carinvoice(),
        '/eventDetails': (context) => const Eventsdetails(),
        '/eventInvoice': (context) => const EventInvoice(),
      },
    );
  }
}
