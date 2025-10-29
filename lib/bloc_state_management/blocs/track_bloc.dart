import 'dart:async';

import '../events/tracks_event.dart';
import '../tracks/track.dart';

// Events come in, and then a state comes out.
class TracksBloc {
  List<Track> _tracks = [];

  // For dealing with the current state of the tracks.
  final _trackStateController = StreamController<List<Track>>();
  // For dealing with user input.
  final _trackEventController = StreamController<TracksEvent>();

  // Takes in tracks.
  StreamSink<List<Track>> get _inTrack => _trackStateController.sink;

  // For state, exposing only a stream which outputs data [Tracks Comming Out].
  Stream<List<Track>> get tracks => _trackStateController.stream;

  // For events, exposing only a sink which is an input [Query Comming In].
  Sink<TracksEvent> get tracksEventSink => _trackEventController.sink;

  TracksBloc() {
    // Whenever there is a new event, we want to map it to a new state.
    _trackEventController.stream.listen((TracksEvent trackEvent) {
      if (trackEvent is TracksByNameEvent) {
        _tracks = [];
      } else {
        _tracks = [];
      }

      _inTrack.add(_tracks);
    });
  }

  void dispose() {
    _trackEventController.close();
    _trackStateController.close();
  }
}
