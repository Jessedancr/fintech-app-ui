import 'package:flutter/material.dart';

class HomeScreenMenuButton extends StatelessWidget {
  final Widget icon;
  final String title;
  const HomeScreenMenuButton({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.all(8),
      width: w * 0.4,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF9D16B), Color(0xFFFAFDA6)],
        ),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 25, backgroundColor: Colors.black, child: icon),
          SizedBox(width: 7),

          Text(title, style: TextStyle(fontSize: 14, color: Colors.black)),
        ],
      ),
    );
  }
}
