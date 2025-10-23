import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/utils/styles.dart';

import '../profile_setting_page.dart';

class SettingTile extends StatelessWidget {
  const SettingTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.sizeOf(context).height * 0.44,
      right: 16,
      left: 16,
      child: Column(
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height * 0.15,
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(
              color: MyColors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: MyColors.black.withOpacity(0.2),
                  offset: const Offset(0, 1),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(() => const ProfileSettingPage());
                    },
                    child: Row(
                      children: [
                        const Icon(Icons.person_outlined),
                        const SizedBox(width: 8),
                        Text(
                          'Edit profile information',
                          style: MyFontStyle.headingText.copyWith(
                            color: MyColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.notifications_none_rounded),
                          const SizedBox(width: 8),
                          Text(
                            'Notifications',
                            style: MyFontStyle.headingText.copyWith(
                              color: MyColors.black,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'ON',
                        style: MyFontStyle.headingText.copyWith(
                          color: MyColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: MediaQuery.sizeOf(context).height * 0.2,
            width: MediaQuery.sizeOf(context).width,
            decoration: BoxDecoration(
              color: MyColors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: MyColors.black.withOpacity(0.2),
                  offset: const Offset(0, 1),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.help_outline),
                      const SizedBox(width: 8),
                      Text(
                        'Help & Support',
                        style: MyFontStyle.headingText.copyWith(
                          color: MyColors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.contact_page_outlined),
                          const SizedBox(width: 8),
                          Text(
                            'Contact Us',
                            style: MyFontStyle.headingText.copyWith(
                              color: MyColors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.lock_outline),
                          const SizedBox(width: 8),
                          Text(
                            'Privacy Policy',
                            style: MyFontStyle.headingText.copyWith(
                              color: MyColors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
