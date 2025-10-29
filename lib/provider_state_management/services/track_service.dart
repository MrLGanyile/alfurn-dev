// Interact with third party APIs and databases.
import '../notifiers/track_change_notifier.dart';
import '../model/tracks/track.dart';

/* The service(boundary class) is always at the boundary of the app, 
hence no need to test it directly, using mocks is a 
convinient way to go. */
class TrackService {
  TrackService();

  // Invoke The Music API To Return All Tracks Having The Passed Name.
  Future<List<TrackChangeNotifier>> getTracksByName(String trackName) async {
    return [];
  }

  // Invoke The Music API To Return All Tracks Having The Passed Name.
  Future<List<TrackChangeNotifier>> getTracksByArtistName(
    String artistName,
  ) async {
    return [];
  }

  Future<void> saveTrack(Track track) async {}
}
