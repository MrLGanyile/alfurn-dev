import 'package:flutter/material.dart';

import '../services/track_service.dart';
import 'track_change_notifier.dart';

class TracksChangeNotifier with ChangeNotifier {
  final TrackService _trackService;

  List<TrackChangeNotifier> _trackChangeNotifiers = [];

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  TracksChangeNotifier(this._trackService);

  List<TrackChangeNotifier> get trackChangeNotifiers => _trackChangeNotifiers;

  // Invoke The Track Service To Return All Tracks Having The Passed Name.
  Future<void> fillTracksByName(String trackName) async {
    await _trackService.getTracksByName(trackName).then((result) {
      _trackChangeNotifiers = result;
      notifyListeners();
    });
  }

  // Invoke The Track Service To Return All Tracks Having The Passed Name. [Tested]
  Future<void> fillTracksByArtistName(String artistName) async {
    _isLoading = true;
    notifyListeners();
    await _trackService.getTracksByArtistName(artistName).then((result) {
      _trackChangeNotifiers = result;
      notifyListeners();
    });
    _isLoading = false;
    notifyListeners();
  }
}
