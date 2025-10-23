import 'package:flutter/material.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/widgets/appbar.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.primaryColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const MyAppBar(
              title: "Notification",
              isHelp: false,
            ),
            Expanded(
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.81,
                decoration: const BoxDecoration(
                  color: MyColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                alignment: Alignment.center,
                child: const Text('No Notifications'),
              ),
            ),
            // Expanded(
            //   child: Container(
            //     decoration: const BoxDecoration(
            //       color: MyColors.white,
            //       borderRadius: BorderRadius.only(
            //         topLeft: Radius.circular(24),
            //         topRight: Radius.circular(24),
            //       ),
            //     ),
            //     child: const Padding(
            //       padding:
            //           EdgeInsets.only(left: 16, top: 24, right: 16, bottom: 24),
            //       child: SingleChildScrollView(
            //         child: Column(
            //           children: [
            //             // Today Heading
            //             NotificationHeading(title: 'Today'),
            //             SizedBox(height: 16),

            //             // Daily Notification Tiles
            //             NotificationTile(),
            //             SizedBox(height: 24),

            //             // Yesterday Heading
            //             NotificationHeading(title: 'Yesterday'),
            //             SizedBox(height: 16),

            //             // Yesterday Notification Tiles
            //             NotificationTile(),
            //             SizedBox(height: 24),

            //             // Week Heading
            //             NotificationHeading(title: 'Week'),
            //             SizedBox(height: 16),

            //             // Week Notification Tiles
            //             NotificationTile(),
            //           ],
            //         ),
            //       ),
            //     ),
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
