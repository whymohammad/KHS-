import 'package:flutter/material.dart';
import 'package:khs/models/notification_model.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/utils/styles.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        itemCount: todayNotificationsList.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 24),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: MyColors.primaryColor.withOpacity(0.3),
                  backgroundImage:
                      AssetImage(todayNotificationsList[index].avatar),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.71,
                      child: Text(
                        todayNotificationsList[index].title,
                        maxLines: 3,
                        style: MyFontStyle.captionText.copyWith(
                          color: MyColors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      todayNotificationsList[index].time,
                      style: MyFontStyle.smallText,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
