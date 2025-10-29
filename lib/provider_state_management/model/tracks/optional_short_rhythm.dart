class OptionalShortRhythm {
  String rhythmId;
  String trackFK;
  List<int> rhythmTimesInMilliseconds;

  OptionalShortRhythm({
    required this.rhythmId,
    required this.trackFK,
    required this.rhythmTimesInMilliseconds,
  });

  Map<String, dynamic> toJson() => {
    'rhythmId': rhythmId,
    'trackFK': trackFK,
    'rhythmTimesInMilliseconds': rhythmTimesInMilliseconds,
  };

  factory OptionalShortRhythm.fromJson(dynamic json) => OptionalShortRhythm(
    rhythmId: json['rhythmId'],
    trackFK: json['trackFK'],
    rhythmTimesInMilliseconds: listWithSeconds(
      json['rhythmTimesInMilliseconds'],
    ),
  );

  static List<int> listWithSeconds(List<dynamic> list) {
    List<int> milliseconds = [];

    for (var i = 0; i < list.length; i++) {
      milliseconds.add(int.parse(list[i]));
    }
    return milliseconds;
  }
}
