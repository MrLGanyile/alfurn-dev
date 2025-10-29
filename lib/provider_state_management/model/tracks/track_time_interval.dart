class TrackTimeInterval {
  String trackTimeIntervalId;
  int startTime;
  int endTime;
  String trackFK;

  TrackTimeInterval({
    required this.trackTimeIntervalId,
    required this.startTime,
    required this.endTime,
    required this.trackFK,
  });

  Map<String, dynamic> toJson() => {
        'trackTimeIntervalId': trackTimeIntervalId,
        'startTime': startTime,
        'endTime': endTime,
        'trackFK': trackFK,
      };

  factory TrackTimeInterval.fromJson(dynamic json) => TrackTimeInterval(
      trackTimeIntervalId: json['trackTimeIntervalId'],
      startTime: json['startTime'],
      endTime: json['endTime'],
      trackFK: json['trackFK']);
}
