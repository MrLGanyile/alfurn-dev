import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../model/friends/friend.dart';

class FriendsService {
  Reference storageReference;
  FirebaseFirestore firestore;

  FriendsService({required this.firestore, required this.storageReference});

  // Read From DB.
  Future<List<Friend>> getAllFriends() {
    return Future.value([]);
  }

  // Read From DB.
  Stream<List<Friend>> getOnlineFriends() {
    return Stream.value([]);
  }

  // Save To DB.
  Future<void> saveFriend(Friend friend) async {}

  // Read From DB.
  Future<Friend?> findFriend(String friendId) async {
    return Friend(
      friendId: '123',
      friendUsername: 'Sah',
      friendImageURL: '../images/image.jpg',
      noOfFollowUps: 33445,
      followedBy: 342,
    );
  }
}
