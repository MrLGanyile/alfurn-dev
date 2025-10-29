import 'package:flutter/material.dart';

import '../model/tracks/track.dart';
import '../services/track_service.dart';

class TrackChangeNotifier with ChangeNotifier {
  final TrackService _trackService;
  Track? _track;

  TrackChangeNotifier(this._trackService);

  Track? get track => _track;
  set track(Track track) {
    _track = track;
    notifyListeners();
  }

  Future<void> saveTrack(Track track) async {}
}
