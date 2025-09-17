import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:test_2/anim_test1.dart';
import 'package:test_2/anim_test2.dart';
import 'package:test_2/animated_scroll.dart';
import 'package:test_2/compass.dart';
import 'package:test_2/count_tween.dart';
import 'package:test_2/firebase_options.dart';
import 'package:test_2/flights_app/FlightsApp.dart';
import 'package:test_2/list_by_month.dart';
import 'package:test_2/otp_screen.dart';
import 'package:test_2/place_cards/place_cards.dart';
import 'package:test_2/quiz_app/quiz_app.dart';
import 'package:test_2/swipe_anime.dart';
import 'package:test_2/swipe_card.dart';
import 'package:test_2/swipe_card2.dart';
import 'package:test_2/tween_test1.dart';
import 'package:test_2/firebase_app/firebase_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TEST',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      routes: {
        "/anim_test1": (context) => AnimTest1(),
        "/anim_test2": (context) => AnimTest2(),
        "/tween_test1": (context) => TweenTest1(),
        "/count_tween": (context) => CountTween(),
        "/swipe_animation": (context) => SwipeAnime(),
        // Need to revisit
        "/swipe_card": (context) => SwipeCard(),
        "/swipe_card2": (context) => SwipeCard2(),
        "/animated_scroll": (context) => AnimatedScroll(),
        "/list_by_month": (context) => ListByMonth(),
        "/otp_screen": (context) => OtpScreen(),
        "/flight_app": (context) => FlightsApp(),
        "/quiz_app": (context) => QuizApp(),
        "/place_cards": (context) => PlaceCards(),
        "/compass": (context) => Compass(),
        "/firebase_app": (context) => MyFirebaseApp(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          getNavButton(title: "Anim Test 1", path: "/anim_test1"),
          getNavButton(title: "Anim Test 2", path: "/anim_test2"),
          getNavButton(title: "Tween Test 1", path: "/tween_test1"),
          getNavButton(title: "Countdown Tween", path: "/count_tween"),
          getNavButton(title: "Swipe Animation", path: "/swipe_animation"),
          getNavButton(title: "Swipe Card", path: "/swipe_card"),
          getNavButton(title: "Swipe Card 2", path: "/swipe_card2"),
          getNavButton(title: "Animated Scroll", path: "/animated_scroll"),
          getNavButton(title: "List By Month", path: "/list_by_month"),
          getNavButton(title: "OTP", path: "/otp_screen"),
          getNavButton(title: "Flight App", path: "/flight_app"),
          getNavButton(title: "Quiz App", path: "/quiz_app"),
          getNavButton(title: "Place Cards", path: "/place_cards"),
          getNavButton(title: "Compass", path: "/compass"),
          getNavButton(title: "Firebase App", path: "/firebase_app"),
        ],
      ),
    );
  }

  Widget getNavButton({required String title, required String path}) {
    return ElevatedButton(
      onPressed: () => {Navigator.pushNamed(context, path)},
      child: Text(title),
    );
  }
}
