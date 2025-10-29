class Reciever {
  String recieverId;
  String recieverUsername;
  String recieverImageURL;
  int noOfFollowUps;
  int followedBy;
  bool? isSelected;
  bool? hasRequestSecondPerformance;
  Reciever({
    required this.recieverId,
    required this.recieverUsername,
    required this.recieverImageURL,
    required this.noOfFollowUps,
    required this.followedBy,
    this.isSelected = false,
    this.hasRequestSecondPerformance = false,
  });

  Map<String, dynamic> toJson() => {
    'recieverId': recieverId,
    'recieverUsername': recieverUsername,
    'recieverImageURL': recieverImageURL,
    'noOfFollowUps': noOfFollowUps,
    'followedBy': followedBy,
    'isSelected': isSelected,
    'hasRequestSecondPerformance': hasRequestSecondPerformance,
  };

  factory Reciever.fromJson(dynamic json) => Reciever(
    recieverId: json['recieverId'],
    recieverUsername: json['recieverUsername'],
    recieverImageURL: json['recieverImageURL'],
    noOfFollowUps: json['noOfFollowUps'],
    followedBy: json['followedBy'],
    isSelected: json['isSelected'],
    hasRequestSecondPerformance: json['hasRequestSecondPerformance'],
  );
}
