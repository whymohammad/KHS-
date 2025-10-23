import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khs/controllers/profile_controller/profile_controller.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/utils/styles.dart';

class ProfileHeader extends StatefulWidget {
  final String docId;

  const ProfileHeader({super.key, required this.docId});

  @override
  State<ProfileHeader> createState() => _ProfileHeaderState();
}

class _ProfileHeaderState extends State<ProfileHeader> {
  final ProfileController controller = Get.put(ProfileController());
  @override
  void initState() {
    super.initState();
    controller.docID.value = widget.docId;
    // Fetch user name and email when widget is initialized
    controller.fetchUserName(widget.docId);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return Positioned(
      top: MediaQuery.sizeOf(context).height * 0.125,
      right: MediaQuery.sizeOf(context).width * 0.14,
      left: MediaQuery.sizeOf(context).width * 0.11,
      child: Column(
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/avatar-4.png'),
          ),
          Positioned(
            top: MediaQuery.sizeOf(context).height * 0.27,
            right: 90,
            child: Obx(
              () => Column(
                children: [
                  Text(
                    controller.userName.value,
                    style: MyFontStyle.tilteText.copyWith(
                      color: MyColors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${controller.email.value} | ${controller.mobileNumber.value}',
                    style: MyFontStyle.smallText,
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
