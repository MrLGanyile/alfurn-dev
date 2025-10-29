import '../friends/reciever.dart';

class FollowUpRecievers {
  String followUpRecieversId;
  String senderFK;
  DateTime dateCreated;
  Set<Reciever> recievers;

  FollowUpRecievers({
    required this.followUpRecieversId,
    required this.senderFK,
    required this.dateCreated,
    required this.recievers,
  });

  Map<String, dynamic> toJson() => {
    'followUpRecieversId': followUpRecieversId,
    'senderFK': senderFK,
    'dateCreated': dateCreated,
    'recievers': recievers,
  };

  factory FollowUpRecievers.fromJson(dynamic json) => FollowUpRecievers(
    followUpRecieversId: json['followUpRecieversId'],
    senderFK: json['senderFK'],
    dateCreated: json['dateCreated'],
    recievers: toSet(json['recievers']),
  );

  static toSet(List<dynamic> list) {
    Set<Reciever> recievers = {};

    for (dynamic item in list) {
      recievers.add(Reciever.fromJson(item));
    }

    return recievers;
  }
}
