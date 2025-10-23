import 'package:flutter/material.dart';
import 'package:khs/utils/styles.dart';

class NotificationHeading extends StatelessWidget {
  const NotificationHeading({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: MyFontStyle.walkTroughText,
        ),
        const SizedBox(width: 10),
        const Icon(Icons.arrow_back, size: 22),
      ],
    );
  }
}
