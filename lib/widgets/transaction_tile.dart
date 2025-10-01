import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TransactionTile extends StatelessWidget {
  final String title;
  final Color backgroundColor;
  final Color iconBackgroundColor;
  final String price;
  const TransactionTile({
    super.key,
    required this.backgroundColor,
    required this.iconBackgroundColor,
    required this.price,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: iconBackgroundColor.withOpacity(0.5),
                child: SvgPicture.asset('assets/food_icon.svg'),
              ),
              SizedBox(width: 10),
              Text(title, style: TextStyle(fontSize: 17, color: Colors.black)),
            ],
          ),
          Text(
            price,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
