import 'package:fintech_app_ui/screens/home_screen.dart';
import 'package:fintech_app_ui/widgets/touchable_opacity.dart';
import 'package:fintech_app_ui/widgets/welcome_screen_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      'Manage Your',
                      style: TextStyle(fontSize: 30, color: Colors.white),
                    ),
                    Text(
                      'FINANCE',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                        color: Color(0xFFF9D16B),
                      ),
                    ),
                  ],
                ),
                // SizedBox(height: 100),

                // * STACK + ILLUSTRATION
                Stack(
                  clipBehavior: Clip.none,
                  alignment: AlignmentGeometry.centerLeft,
                  children: [
                    Container(
                      height: 400,
                      decoration: BoxDecoration(
                        color: Color(0xFF313179),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    // Illustration
                    Positioned(
                      top: -70,
                      child: Image.asset(
                        'assets/welcome_screen_illustration.png',
                      ),
                    ),

                    // Left star
                    SvgPicture.asset('assets/star.svg'),

                    // Heart
                    Positioned(
                      right: 10,
                      child: SvgPicture.asset('assets/heart.svg'),
                    ),

                    Positioned(
                      right: 20,
                      bottom: 40,
                      child: SvgPicture.asset('assets/star.svg'),
                    ),

                    // * Bottom circle
                    Positioned(
                      bottom: -50,
                      left: 60,
                      right: 60,
                      child: TouchableOpacity(
                        onTap: () {
                          Get.to(
                            () => HomeScreen(),
                            transition: Transition.fadeIn,
                            duration: Duration(milliseconds: 450),
                          );
                        },
                        child: WelcomeScreenButton(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
