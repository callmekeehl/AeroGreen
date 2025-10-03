import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:gban_store/constants/colors.dart';
import 'package:gban_store/screens/home_screen.dart';
import 'package:gban_store/utils/screen_size.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();


  const SplashScreen({super.key});
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Wait 3 seconds then navigate to home
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(decoration: BoxDecoration(color: green2,
            /*gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    blackColor,
                    darkBlue
                  ]
              )*/
          )
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: AppMedia.height(context) * 0.2,
                  width: AppMedia.width(context) * 0.4,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("assets/images/logo.png"))
                  ),
                ),
                ScaleAnimatedTextKit(
                  text: ["AeroGreen"],
                  textStyle: TextStyle(
                    fontSize: 50,
                    color: green1,
                    fontWeight: FontWeight.w900,
                  ),
                  duration: Duration(seconds: 3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}