class FollowUp {
  String? followUpId;
  String? viewableDanceFK;
  String? publishableDanceFK;
  String? trackURL;
  String? trackName;
  String? trackArtists;
  String? videoToFollowURL;
  String? typeIPerformanceVideoURL;
  Set<String>? typeIPerformanceRecipients;
  String? typeIIPerformanceVideoURL;
  Set<String>? typeIIPerformanceRecipients;
  DateTime? dateCreated;

  FollowUp({
    this.followUpId,
    this.viewableDanceFK,
    this.publishableDanceFK,
    this.trackURL,
    this.trackName,
    this.trackArtists,
    this.videoToFollowURL,
    this.typeIPerformanceVideoURL,
    this.typeIPerformanceRecipients,
    this.typeIIPerformanceVideoURL,
    this.typeIIPerformanceRecipients,
    this.dateCreated,
  });

  // Determines whether or not all the fields are not null.
  // Unit Testing Completed.
  bool readyToSave() {
    return followUpId != null &&
        followUpId!.isNotEmpty &&
        viewableDanceFK != null &&
        viewableDanceFK!.isNotEmpty &&
        publishableDanceFK != null &&
        publishableDanceFK!.isNotEmpty &&
        trackURL != null &&
        trackURL!.isNotEmpty &&
        trackName != null &&
        trackName!.isNotEmpty &&
        trackArtists != null &&
        trackArtists!.isNotEmpty &&
        videoToFollowURL != null &&
        videoToFollowURL!.isNotEmpty &&
        typeIPerformanceVideoURL != null &&
        typeIPerformanceVideoURL!.isNotEmpty &&
        typeIPerformanceRecipients != null &&
        typeIPerformanceRecipients!.isNotEmpty &&
        typeIIPerformanceVideoURL != null &&
        typeIIPerformanceVideoURL!.isNotEmpty &&
        typeIIPerformanceRecipients != null;
  }

  // Determines whether or not all the fields are valid.
  bool isValid() {
    return readyToSave() &&
        viewableDanceFK == publishableDanceFK &&
        _isValidVideoToFollowURL() &&
        _isValidTypeIPerformanceVideoURL() &&
        _hasEnoughType1PerformanceRecipients() &&
        _isValidTypeIIPerformanceVideoURL() &&
        typeIIPerformanceRecipients!.isEmpty &&
        dateCreated == null;
  }

  // There should be at least 3 type I performance recepints.
  bool _hasEnoughType1PerformanceRecipients() {
    return typeIPerformanceRecipients!.length > 3;
  }

  bool _isValidVideoToFollowURL() {
    return false;
  }

  /* All type one performance video urls starts with 
  'area_name/user_id/type_1/ and ends with .mp4*/
  bool _isValidTypeIPerformanceVideoURL() {
    return false;
  }

  /* All type one performance video urls starts with 
  'area_name/user_id/type_2/ and ends with .mp4*/
  bool _isValidTypeIIPerformanceVideoURL() {
    return false;
  }

  // Adds type I performance reciever.
  void addTypeIPerformanceReciever(String recieverId) {
    if (typeIPerformanceRecipients != null) {
      typeIPerformanceRecipients!.add(recieverId);
    }
  }

  // Adds type II performance reciever.
  void removeType1PerformanceReciever(String recieverId) {
    if (typeIPerformanceRecipients != null) {
      typeIPerformanceRecipients!.remove(recieverId);
    }
  }

  Map<String, dynamic> toJson() => {
    'followUpId': followUpId,
    'viewableDanceFK': viewableDanceFK,
    'publishableDanceFK': publishableDanceFK,
    'trackURL': trackURL,
    'trackName': trackName,
    'trackArtists': trackArtists,
    'videoToFollowURL': videoToFollowURL,
    'typeIPerformanceVideoURL': typeIPerformanceVideoURL,
    'typeIPerformanceRecipients': typeIPerformanceRecipients?.toList(),
    'typeIIPerformanceVideoURL': typeIIPerformanceVideoURL,
    'typeIIPerformanceRecipients': typeIIPerformanceRecipients?.toList(),
    'dateCreated': dateCreated,
  };

  factory FollowUp.fromJson(dynamic json) => FollowUp(
    followUpId: json['followUpId'],
    viewableDanceFK: json['viewableDanceFK'],
    publishableDanceFK: json['publishableDanceFK'],
    trackURL: json['trackURL'],
    trackName: json['trackName'],
    trackArtists: json['trackArtists'],
    videoToFollowURL: json['videoToFollowURL'],
    typeIPerformanceVideoURL: json['typeIPerformanceVideoURL'],
    typeIPerformanceRecipients: toSet(json['typeIPerformanceRecipients']),
    typeIIPerformanceVideoURL: json['typeIIPerformanceVideoURL'],
    typeIIPerformanceRecipients: toSet(json['typeIIPerformanceRecipients']),
    dateCreated: json['dateCreated'],
  );

  static Set<String> toSet(List<dynamic> recieptents) {
    Set<String> set = {};

    for (dynamic recieptent in recieptents) {
      set.add(recieptent);
    }

    return set;
  }
}
