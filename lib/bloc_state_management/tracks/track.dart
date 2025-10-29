class Track {
  String? trackId;
  String? trackURL;
  int? trackPeriodInMilliseconds;
  String? trackName;
  List<String>? artists;
  String? genre;
  int? year;
  String? albumName;
  // The number of times this track is used during dance publication.
  int frequency;

  Track({
    this.trackId,
    this.trackPeriodInMilliseconds,
    this.trackURL,
    this.trackName,
    this.artists,
    this.genre,
    this.year,
    this.albumName,
    required this.frequency,
  });

  bool readyToSave() {
    return false;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    return other is Track && other.trackId == trackId;
  }

  @override
  int get hashCode => trackId.hashCode ^ trackName.hashCode;

  Map<String, dynamic> toJson() => {
    'trackId': trackId,
    'trackPeriodInMilliseconds': trackPeriodInMilliseconds,
    'trackURL': trackURL,
    'trackName': trackName,
    'artists': artists,
    'genre': genre,
    'year': year,
    'frequency': frequency,
  };

  factory Track.fromJson(dynamic json) => Track(
    trackId: json['trackId'],
    trackPeriodInMilliseconds: json['trackPeriodInMilliseconds'],
    trackURL: json['trackURL'],
    trackName: json['trackName'],
    artists: toList(json['artists']),
    genre: json['genre'],
    year: json['year'],
    frequency: json['frequency'],
  );

  static List<String> toList(List<dynamic> artists) {
    List<String> list = [];

    for (dynamic artist in artists) {
      list.add(artist);
    }

    return list;
  }
}
