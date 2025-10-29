import 'package:alfood_dev/provider_state_management/notifiers/track_change_notifier.dart';
import 'package:alfood_dev/provider_state_management/services/friends_service.dart';
import 'package:alfood_dev/provider_state_management/services/track_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/friends/friend.dart';
import '../notifiers/friends_notifier.dart';
import '../notifiers/tracks_change_notifier.dart';

class ScreenForWidgetTesting2 extends StatelessWidget {
  FriendsNotifier friendsNotifier = FriendsNotifier(
    friendsService: FriendsService(
      firestore: FirebaseFirestore.instance,
      storageReference: FirebaseStorage.instance.ref(),
    ),
  );
  ScreenForWidgetTesting2();
  @override
  Widget build(BuildContext context) => Scaffold(
    // final trackChangeNotifier = Provider.of<TrackChangeNotifier>(context)
    body: FutureBuilder<Friend?>(
      future: friendsNotifier.findFriend('123'),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          // Display your UI
          return Center(child: Text('Centered Publish Widget'));
        } else if (snapshot.hasError) {
          // Display your UI
          return Center(child: Text('Centered Publish Widget'));
        } else {
          // Display Progress Bar
          return CircularProgressIndicator(color: Colors.green);
        }
      },
    ),
  );
}
