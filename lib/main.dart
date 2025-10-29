import 'package:alfood_dev/bloc_state_management/blocs/track_bloc.dart';
import 'package:alfood_dev/bloc_state_management/events/tracks_event.dart';
import 'package:alfood_dev/provider_state_management/pages/screen_for_widget_testing.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:firebase_phone_auth_handler/firebase_phone_auth_handler.dart';

import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';

import 'provider_state_management/notifiers/track_change_notifier.dart'
    show TrackChangeNotifier;
import 'provider_state_management/model/tracks/track.dart';
import 'provider_state_management/pages/publish_widget.dart';
import 'provider_state_management/pages/start_screen.dart';
import 'provider_state_management/services/track_service.dart';

// Testing framework(mocha) not yet intalled.
Future main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp().then((value) {
    /*
  // Ideal time to initialize
  await FirebaseAuth.instance.useAuthEmulator('127.0.0.1', 9099);
  await FirebaseStorage //.instance

          .instanceFor(bucket: "gs://alcoholic-expressions.appspot.com/")
      .useStorageEmulator('127.0.0.1', 9199);
  FirebaseFunctions.instance.useFunctionsEmulator('127.0.0.1', 5001);
  FirebaseFirestore.instance.useFirestoreEmulator('127.0.0.1', 8080); */

    runApp(MyApplication());
  });
}

class MyApplication extends StatelessWidget {
  MyApplication({super.key});

  static String title = 'Just Dance';

  static double backArrowFontSize = 20;
  static Color backArrowColor = Colors.blue;
  static double backArrowTitleFontSize = 14;
  static Color backArrowTitleColor = Colors.pink;

  static EdgeInsets storeDataPadding = const EdgeInsets.only(
    left: 20,
    right: 20,
    top: 10,
  );

  //static Color scaffoldColor = const Color.fromARGB(240, 23, 212, 212);
  static Color scaffoldColor = const Color.fromARGB(31, 1, 24, 24);

  static Color scaffoldBodyColor = const Color.fromARGB(255, 173, 235, 229);

  static Color attractiveColor1 = Colors.pink;
  static Color attractiveColor2 = Colors.purple;

  static LinearGradient priceslinearGradient = const LinearGradient(
    colors: [Colors.white, Color.fromARGB(255, 44, 35, 46)],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );

  static Color textColor = const Color.fromARGB(255, 154, 46, 173);
  static double infoTextFontSize = 15;

  static Color storeInfoTextColor = Colors.lightBlue;
  //static Color storeInfoTextColor = const Color.fromARGB(169, 27, 3, 114);

  static Color storesTextColor = const Color.fromARGB(255, 40, 236, 210);
  static Color storesSpecialTextColor = const Color.fromARGB(255, 244, 3, 184);

  //static Color headingColor = const Color.fromARGB(169, 106, 3, 124);

  static Color logoColor1 = Colors.green;
  static Color logoColor2 = Colors.blue;

  static String userPhoneNumber = '';

  static BoxDecoration userThoughtsAreaDecoration = const BoxDecoration(
    color: Color.fromARGB(255, 190, 183, 209),
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(30),
      topRight: Radius.circular(30),
    ),
  );

  static BoxDecoration userThoughtsDecoration = const BoxDecoration(
    color: Color.fromARGB(255, 182, 142, 189),
    borderRadius: BorderRadius.only(
      bottomRight: Radius.circular(20),
      topRight: Radius.circular(20),
    ),
  );

  static TextStyle usernameStyle = const TextStyle(
    color: Colors.grey,
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );

  static TextStyle userMessageStyle = const TextStyle(
    color: Colors.blueGrey,
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );

  static double playCompetitionIconFontSize = 75;
  static double alarmIconFontSize = 60;

  // Suppose to create it once and pass it down in the widget tree.
  final TracksBloc tracksBloc = TracksBloc();

  /*
  @override
  void dispose() {
    tracksBloc.dispose();
  } */

  @override
  Widget build(BuildContext context) {
    return FirebasePhoneAuthProvider(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Just Dance',
        theme: ThemeData(
          primaryColor: const Color.fromARGB(115, 231, 195, 214),
          secondaryHeaderColor: const Color.fromARGB(115, 231, 195, 214),
        ),

        home: ScreenForWidgetTesting(),
      ),
    );
  }
}
