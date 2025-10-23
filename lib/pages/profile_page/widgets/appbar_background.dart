import 'package:flutter/material.dart';
import 'package:khs/utils/colors.dart';

class ProfileSettingsHeader extends StatelessWidget {
  const ProfileSettingsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: MediaQuery.sizeOf(context).width / 2.8,
      child: Column(
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/avatar-4.png'),
          ),
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: MyColors.lightGray,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(
                color: MyColors.white,
                width: 2.5,
              ),
            ),
            child: const Icon(Icons.edit),
          ),
        ],
      ),
    );
  }
}
