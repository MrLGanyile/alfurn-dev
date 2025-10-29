import 'package:alfood_dev/provider_state_management/notifiers/track_change_notifier.dart';
import 'package:alfood_dev/provider_state_management/notifiers/tracks_change_notifier.dart';
import 'package:alfood_dev/provider_state_management/services/track_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class TrackServiceMock extends Mock implements TrackService {}

main() {
  // System Under Test (sut)
  late TracksChangeNotifier tracksChangeNotifier;
  late TrackService trackService;

  late List<TrackChangeNotifier> trackChangeNotifiers;

  String artistName = 'Drake';

  setUpAll(() {
    // Add A Few Objects.
    trackChangeNotifiers = [];
  });

  // Execute before each test.
  setUp(() {
    trackService = TrackServiceMock();
    tracksChangeNotifier = TracksChangeNotifier(trackService);
  });

  // The .thenAnswer(...) function is called when the return type is Future, otherwise use .thenReturn(...).
  void arrangeReturnedTracks(artistNameOrTrackName, isTrackNameQuery) {
    if (isTrackNameQuery) {
      when(
        () => trackService.getTracksByName(artistNameOrTrackName),
      ).thenAnswer((_) async => trackChangeNotifiers);
    } else {
      when(
        () => trackService.getTracksByArtistName(artistNameOrTrackName),
      ).thenAnswer((_) async => trackChangeNotifiers);
    }
  }

  test(
    'Given A TracksChangeNotifier Object, When It Is Initialized, '
    '_trackChangeNotifiers Should Be Empty And _isLoading Should Be False',
    () {
      // Arrange

      // Act

      // Asset
      expect(tracksChangeNotifier.trackChangeNotifiers, []);
      expect(tracksChangeNotifier.isLoading, false);
    },
  );

  test(
    'Given A TracksChangeNotifier Object, When fillTracksByArtistName Is Called, '
    'The TrackService getTracksByName Should Be Called Once.',
    () async {
      // Arrange

      arrangeReturnedTracks(artistName, false);

      // Act
      await tracksChangeNotifier.fillTracksByArtistName(artistName);

      // Asset
      // The line below would fail without the above when implementation.
      verify(() => trackService.getTracksByArtistName(artistName)).called(1);
    },
  );

  test(
    'Given A TracksChangeNotifier Object, When It fillTracksByArtistName Is Invoked, '
    'Before It Finishes _isLoading Is True.',
    () async {
      // Arrange
      arrangeReturnedTracks(artistName, false);

      // Act
      final future = tracksChangeNotifier.fillTracksByArtistName(artistName);

      // Asset
      expect(tracksChangeNotifier.isLoading, true);
      await future;
      expect(tracksChangeNotifier.isLoading, false);
    },
  );

  test(
    'Given A TracksChangeNotifier Object, When It fillTracksByArtistName Is Invoked, '
    'After It Finishes trackChangeNotifiers Should Be Filled With New Data.',
    () async {
      // Arrange
      arrangeReturnedTracks(artistName, false);
      final expectedList = [];

      // Act
      await tracksChangeNotifier.fillTracksByArtistName(artistName);

      // Asset
      expect(tracksChangeNotifier.trackChangeNotifiers, expectedList);
    },
  );

  test(
    'Given A TracksChangeNotifier Object, When It fillTracksByArtistName Is Invoked, '
    'After It Finishes isLoading Should Be False.',
    () async {
      // Arrange
      arrangeReturnedTracks(artistName, false);

      // Act
      await tracksChangeNotifier.fillTracksByArtistName(artistName);

      // Asset
      expect(tracksChangeNotifier.isLoading, false);
    },
  );
}
