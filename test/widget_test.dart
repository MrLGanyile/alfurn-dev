// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:alfood_dev/provider_state_management/notifiers/tracks_change_notifier.dart';
import 'package:alfood_dev/provider_state_management/pages/screen_for_widget_testing.dart';
import 'package:alfood_dev/provider_state_management/services/track_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

class TrackServiceMock extends Mock implements TrackService {}

void main() {
  testWidgets('Basic App Widget Testing Functions.', (tester) async {
    await tester.pumpWidget(MaterialApp(home: ScreenForWidgetTesting()));

    final publishText = find.text('Publish Widget');
    expect(publishText, findsOneWidget);

    final iconButton = find.byType(IconButton);
    expect(iconButton, findsOneWidget);

    var initialText = find.text('');
    expect(initialText, findsOneWidget);

    // Suppose to change text content but does not.
    await tester.tap(iconButton);

    await tester.pump(); // Equivalent To setState

    final finder3 = find.text('');

    expect(finder3, findsNothing);

    /*
      final center = find.byType(Center);
      expect(center, findsNWidgets(2));

      
      final progressIndicator = find.byWidget(CircularProgressIndicator());
      expect(progressIndicator, findsOneWidget); */
  });

  testWidgets('API Calling Widget Testing Functions', (tester) async {
    TracksChangeNotifier trackChangeNotifier = TracksChangeNotifier(
      TrackServiceMock(),
    );
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: trackChangeNotifier,
        child: MaterialApp(
          home: Scaffold(
            body: Consumer<TracksChangeNotifier>(
              builder: (context, tracksChangeNotifier, child) {
                /*if (tracksChangeNotifier.isLoading) {
                // Display Progress Bar
                return CircularProgressIndicator(color: Colors.green);
              } else {
                // Display your UI
                return Center(child: Text('Centered Publish Widget'));
              }*/
                return Center(child: Text('Centered Publish Widget'));
              },
              child: Text('Publish Widget'),
            ),
          ),
        ),
      ),
    );

    final publishText = find.text('Centered Publish Widget');
    expect(publishText, findsOneWidget);
  });

  /*
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApplication());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });

  */
}
