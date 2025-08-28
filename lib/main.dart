import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecopal/screens/login_screen.dart'; 
import 'package:ecopal/providers/habit_provider.dart';
import 'package:ecopal/providers/challenge_provider.dart';
import 'package:ecopal/providers/tip_provider.dart';
import 'package:ecopal/providers/community_location_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => HabitProvider()),
        ChangeNotifierProvider(create: (context) => ChallengeProvider()),
        ChangeNotifierProvider(create: (context) => TipProvider()),
        ChangeNotifierProvider(create: (context) => CommunityLocationProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoPal',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginScreen(), 
      debugShowCheckedModeBanner: false,
    );
  }
}