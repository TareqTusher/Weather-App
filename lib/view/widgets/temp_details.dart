import 'package:flutter/material.dart';

class TempDetails extends StatelessWidget {
  const TempDetails({super.key, required this.image, required this.text, required this.dateTime});

  final String image;
  final String text;
  final String dateTime;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(image, height: 40, width: 40),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(color: Colors.white54, fontSize: 16),
            ),
            Text(dateTime, style: TextStyle(color: Colors.white, fontSize: 16)),
          ],
        ),
      ],
    );
  }
}
