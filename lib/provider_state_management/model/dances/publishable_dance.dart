import '../locations/supported_area.dart';
import '../tracks/optional_short_rhythm.dart';
import '../tracks/track_time_interval.dart';

class PublishableDance {
  String? publishableDanceId;
  String? trackURL;
  String? recordedVideoURL;
  OptionalShortRhythm? optionalShortRhythm;
  TrackTimeInterval? trackTimeInterval;
  DateTime? dateCreated;
  SupportedArea? creatorSupportedArea;

  PublishableDance({
    this.publishableDanceId,
    this.trackURL,
    this.recordedVideoURL,
    this.optionalShortRhythm,
    this.trackTimeInterval,
    this.dateCreated,
    this.creatorSupportedArea,
  });

  bool readyToSave() {
    return false;
  }

  Map<String, dynamic> toJson() => {
    'publishableDanceId': publishableDanceId,
    'trackURL': trackURL,
    'recordedVideoURL': recordedVideoURL,
    'optionalShortRhythm': optionalShortRhythm?.toJson(),
    'trackTimeInterval': trackTimeInterval?.toJson(),
    'dateCreated': dateCreated,
    'creatorSupportedArea': creatorSupportedArea?.toJson(),
  };

  factory PublishableDance.fromJson(dynamic json) => PublishableDance(
    publishableDanceId: json['publishableDanceId'],
    trackURL: json['trackURL'],
    recordedVideoURL: json['recordedVideoURL'],
    optionalShortRhythm: OptionalShortRhythm.fromJson(
      json['optionalShortRhythm'],
    ),
    trackTimeInterval: TrackTimeInterval.fromJson(json['trackTimeInterval']),
    dateCreated: json['dateCreated'],
    creatorSupportedArea: SupportedArea.fromJson(json['creatorSupportedArea']),
  );

  static List<int> toList(List<dynamic> times) {
    List<int> list = [];

    for (dynamic number in times) {
      list.add(number);
    }

    return list;
  }
}
