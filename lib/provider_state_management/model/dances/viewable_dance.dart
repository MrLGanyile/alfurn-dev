class ViewableDance {
  String? viewableDanceId;
  String? trackTimeIntervalFK;
  String? creatorImageURL;
  String? trackName;
  String? artists;
  int? creatorNoOfFollowers;
  int? danceNoOfFollowers;
  String? recordedVideoURL;

  ViewableDance({
    this.viewableDanceId,
    this.trackTimeIntervalFK,
    this.creatorImageURL,
    this.trackName,
    this.artists,
    this.creatorNoOfFollowers,
    this.danceNoOfFollowers,
    this.recordedVideoURL,
  });

  bool readyToSave() {
    return false;
  }

  Map<String, dynamic> toJson() => {
    'viewableDanceId': viewableDanceId,
    'trackTimeIntervalFK': trackTimeIntervalFK,
    'creatorImageURL': creatorImageURL,
    'trackName': trackName,
    'artists': artists,
    'creatorNoOfFollowers': creatorNoOfFollowers,
    'danceNoOfFollowers': danceNoOfFollowers,
    'recordedVideoURL': recordedVideoURL,
  };

  factory ViewableDance.fromJson(dynamic json) => ViewableDance(
    viewableDanceId: json['viewableDanceId'],
    trackTimeIntervalFK: json['trackTimeIntervalFK'],
    creatorImageURL: json['creatorImageURL'],
    trackName: json['trackName'],
    artists: json['artists'],
    creatorNoOfFollowers: json['creatorNoOfFollowers'],
    danceNoOfFollowers: json['danceNoOfFollowers'],
    recordedVideoURL: json['recordedVideoURL'],
  );

  static List<int> toList(List<dynamic> times) {
    List<int> list = [];

    for (dynamic number in times) {
      list.add(number);
    }

    return list;
  }
}
