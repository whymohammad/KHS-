import 'package:flutter/material.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/utils/styles.dart';

import 'personalinfo_field.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      top: MediaQuery.sizeOf(context).width / 2.6,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: MyFontStyle.walkTroughText.copyWith(
                color: MyColors.black,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 24),
            const PersonalInfoField(
              title: 'Username',
              value: 'asifktk786',
            ),
            const SizedBox(height: 16),
            const PersonalInfoField(
              title: 'Email',
              value: 'asifktk786@gmail.com',
            ),
            const SizedBox(height: 16),
            const PersonalInfoField(
              title: 'Mobile Number',
              value: '03353535330',
            ),
            const SizedBox(height: 16),
            const PersonalInfoField(
              title: 'Address',
              value: 'Model Town Plaza',
            ),
          ],
        ),
      ),
    );
  }
}
