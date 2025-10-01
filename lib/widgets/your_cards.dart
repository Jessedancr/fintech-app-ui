import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class YourCards extends StatelessWidget {
  const YourCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Transform(
          // * CLAUDE
          alignment: FractionalOffset.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0005) // perspective
            ..rotateX(0.6)
            ..rotateZ(-0.04),

          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 13),
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.grey[800],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset('assets/mastercard_icon.svg'),
                Text('Eur', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),

        Positioned(
          bottom: -150,
          left: 0,
          right: 0,
          child: Transform(
            // * CLAUDE
            alignment: FractionalOffset.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0005) // perspective
              ..rotateX(0.6)
              ..rotateZ(-0.04),

            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 13),
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF7474F4),
                    Color(0xFF6565E9),
                    Color(0xFF4F4FB9),
                    Color(0xFF313179),
                  ],
                  end: AlignmentGeometry.bottomRight,
                  begin: AlignmentGeometry.topLeft,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset('assets/mastercard_icon.svg'),
                      Text('USD', style: TextStyle(color: Colors.white)),
                    ],
                  ),

                  // * Name on card
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ikemefuna Jesse',
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      Text(
                        '5276 5786 6758 9090',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
