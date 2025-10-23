// ProfileSettingPage.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:khs/controllers/profile_controller/profile_controller.dart';
import 'package:khs/pages/profile_page/widgets/personalinfo_field.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/utils/styles.dart';
import 'package:khs/widgets/appbar.dart';
import 'package:khs/widgets/button.dart';

class ProfileSettingPage extends StatefulWidget {
  const ProfileSettingPage({Key? key}) : super(key: key);

  @override
  State<ProfileSettingPage> createState() => _ProfileSettingPageState();
}

class _ProfileSettingPageState extends State<ProfileSettingPage> {
  late QuerySnapshot userDoc;
  final controller = Get.put(ProfileController());

  String? userId;

  String? docId;
  TextEditingController? newFullName;
  TextEditingController? email;
  TextEditingController? newAddress;
  TextEditingController? newMobileNumber;

  Future fetchDocId() async {
    userDoc = await FirebaseFirestore.instance
        .collection('users')
        .where('uID', isEqualTo: userId)
        .get();
    if (userDoc.docs.isNotEmpty) {
      // Assuming there's only one document with the given userId
      docId = userDoc.docs.first.id;
      // print('Document ID: $docId');
    } else {
      // print('No document found with the specified userId.');
    }
  }

  @override
  void initState() {
    userId = FirebaseAuth.instance.currentUser!.uid;

    fetchDocId();

    newFullName = TextEditingController(text: controller.userName.value);

    email = TextEditingController(text: controller.email.value);

    newMobileNumber =
        TextEditingController(text: controller.mobileNumber.value);

    newAddress = TextEditingController(text: controller.address.value);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            const MyAppBar(
              title: "Profile Setting",
              isHelp: false,
            ),
            Expanded(
              child: Container(
                width: MediaQuery.of(context).size.width,
                decoration: const BoxDecoration(
                  color: MyColors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 24),
                  child: Stack(
                    children: [
                      Positioned(
                        right: MediaQuery.of(context).size.width / 2.8,
                        child: const CircleAvatar(
                          radius: 60,
                          backgroundImage:
                              AssetImage('assets/images/avatar-4.png'),
                        ),
                      ),
                      Positioned(
                        right: MediaQuery.of(context).size.width / 2.8,
                        top: MediaQuery.of(context).size.height * 0.09,
                        child: Container(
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
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        top: MediaQuery.of(context).size.width / 2.6,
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
                              PersonalInfoField(
                                title: 'Username',
                                controller: newFullName,
                                onChanged: (newlvalue) {
                                  newFullName!.text = newlvalue;
                                },
                              ),
                              const SizedBox(height: 16),
                              PersonalInfoField(
                                title: 'Email',
                                controller: email,
                                isEnabled: false,
                              ),
                              const SizedBox(height: 16),
                              PersonalInfoField(
                                title: 'Mobile Number',
                                maxLength: 11,
                                onChanged: (newlvalue) {
                                  newMobileNumber!.text = newlvalue;
                                },
                                controller: newMobileNumber,
                              ),
                              const SizedBox(height: 16),
                              PersonalInfoField(
                                title: 'Address',
                                controller: newAddress,
                                onChanged: (newlvalue) {
                                  newAddress!.text = newlvalue;
                                },
                              ),
                              const SizedBox(height: 24),

                              // Update Button
                              MyButton(
                                  btnText: 'Update',
                                  onTap: () {
                                    // FirebaseAuth.instance.currentUser;

                                    // print(
                                    //     '----------pppppp ID: $docId----------');

                                    controller.updateProfile(
                                      docId!,
                                      newFullName!.text,
                                      newMobileNumber!.text,
                                      newAddress!.text,
                                    );
                                  }),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
