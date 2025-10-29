import 'friend_state.dart';

class Friend {
  String friendId;
  String friendUsername;
  String friendImageURL;
  int noOfFollowUps;
  int followedBy;
  FriendState? friendState;
  Friend({
    required this.friendId,
    required this.friendUsername,
    required this.friendImageURL,
    required this.noOfFollowUps,
    required this.followedBy,
    this.friendState = FriendState.offline,
  });

  Map<String, dynamic> toJson() => {
    'friendId': friendId,
    'friendUsername': friendUsername,
    'friendImageURL': friendImageURL,
    'noOfFollowUps': noOfFollowUps,
    'followedBy': followedBy,
    'friendState': friendState,
  };

  factory Friend.fromJson(dynamic json) => Friend(
    friendId: json['friendId'],
    friendUsername: json['friendUsername'],
    friendImageURL: json['friendImageURL'],
    noOfFollowUps: json['noOfFollowUps'],
    followedBy: json['followedBy'],
    friendState: json['friendState'],
  );
}
