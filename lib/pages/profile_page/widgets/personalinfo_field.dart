import 'package:flutter/material.dart';
import 'package:khs/utils/colors.dart';
import 'package:khs/utils/styles.dart';

class PersonalInfoField extends StatelessWidget {
  const PersonalInfoField({
    Key? key,
    required this.title,
    this.value,
    this.controller,
    this.isEnabled = true,
    this.onChanged,
    this.maxLength,
  }) : super(key: key);

  final String title;
  final String? value;
  final TextEditingController? controller;
  final bool isEnabled;
  final void Function(String)? onChanged;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 50,
      decoration: BoxDecoration(
        color: MyColors.lightGray.withOpacity(0.25),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: MyFontStyle.mediumText.copyWith(color: MyColors.black),
            ),
            const SizedBox(width: 80),
            Expanded(
              flex: 1,
              child: TextField(
                maxLines: 1,
                maxLength: maxLength,
                enabled: isEnabled,
                textAlign: TextAlign.right,
                controller: controller,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  counterText: '',
                ),
                onChanged: onChanged,
                onSubmitted: (value) {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
