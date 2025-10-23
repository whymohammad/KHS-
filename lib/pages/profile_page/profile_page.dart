// ignore_for_file: unused_local_variable, non_constant_identifier_names

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:khs/pages/profile_page/widgets/setting_tile.dart';
import 'package:khs/utils/colors.dart';

import 'widgets/profile_header.dart';

class PersonPage extends StatefulWidget {
  const PersonPage({super.key});

  @override
  State<PersonPage> createState() => _PersonPageState();
}

class _PersonPageState extends State<PersonPage> {
  String? docId;

  String? userId;
  late QuerySnapshot userDoc;

  @override
  void initState() {
    // print('----------DOCID: ${FetchDocId()}---------------');
    // print('----------USER ID: $userId---------------');
    super.initState();
    fetchDocId();
  }

  Future fetchDocId() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      userId = user.uid;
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
  }

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser!.uid;

    final userDoc = FirebaseFirestore.instance
        .collection('users')
        .where('userId', isEqualTo: userId)
        .get();

    return Scaffold(
      backgroundColor: MyColors.white,
      body: FutureBuilder<QuerySnapshot>(
        future: userDoc,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else {
            return Stack(
              children: [
                // Header Background Image
                Image(
                  height: MediaQuery.of(context).size.height * 0.2,
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.cover,
                  image: const AssetImage('assets/images/profile-bg.png'),
                ),

                // Empty Container
                Container(),

                // Header
                ProfileHeader(docId: docId!),

                // Setting Cards
                const SettingTile(),
              ],
            );
          }
        },
      ),
    );
  }
}
