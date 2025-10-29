import 'package:alfood_dev/provider_state_management/services/friends_service.dart';
import 'package:flutter/material.dart';

import '../model/friends/friend.dart';

class FriendsNotifier extends ChangeNotifier {
  late List<Friend> _friends;
  FriendsService friendsService;

  FriendsNotifier({required this.friendsService});

  get friends => _friends;

  Future<void> getFriends() async {
    friendsService.getAllFriends().then((friends) {
      _friends = friends;
      notifyListeners();
    });
  }

  Future<void> saveFriend(Friend friend) async {}

  Future<Friend?> findFriend(String friendId) async {
    return friendsService.findFriend(friendId);
  }
}
