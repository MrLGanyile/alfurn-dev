import 'package:alfood_dev/provider_state_management/notifiers/track_change_notifier.dart';
import 'package:alfood_dev/provider_state_management/services/track_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../notifiers/tracks_change_notifier.dart';

class PublishWidget extends StatelessWidget {
  PublishWidget();
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) => TrackChangeNotifier(TrackService()),
    child: Scaffold(
      // final trackChangeNotifier = Provider.of<TrackChangeNotifier>(context)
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
  );
}
