import 'package:flutter/material.dart';
import 'package:khs/utils/colors.dart';

import 'appbar_background.dart';
import 'settings.dart';

class ProfileSettingBody extends StatelessWidget {
  const ProfileSettingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        decoration: const BoxDecoration(
          color: MyColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: const Padding(
          padding: EdgeInsets.only(top: 24),
          child: Stack(
            children: [
              // Header
              ProfileSettingsHeader(),

              // Settings
              Settings(),
            ],
          ),
        ),
      ),
    );
  }
}
