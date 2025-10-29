import 'package:alfood_dev/provider_state_management/pages/start_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFirestore extends Mock implements FirebaseFirestore {}

class MockFirebaseFunctions extends Mock implements FirebaseFunctions {}

class MockAuth extends Mock implements FirebaseAuth {}

class MockStorage extends Mock implements Reference {}

void main() {
  late MockFirestore firestore;
  late MockFirebaseFunctions functions;
  late MockAuth auth;
  late MockStorage storageReference;

  late String forYou, create, fans, network, incorrectTitle;

  late Finder mineTab, publishTab, friendsTab, connectTab;

  setUpAll(() {
    firestore = MockFirestore();
    functions = MockFirebaseFunctions();
    auth = MockAuth();
    storageReference = MockStorage();

    forYou = 'For You';
    create = 'Create';
    fans = 'Fans';
    network = 'Network';
    incorrectTitle = 'xxx';

    mineTab = find.byKey(Key("Mine Tab"));
    publishTab = find.byKey(Key("Publish Tab"));
    friendsTab = find.byKey(Key("Friends Tab"));
    connectTab = find.byKey(Key("Connect Tab"));
  });

  testWidgets(
    '''Given The Start Screen, The App Bar Has A Title, 4 Tabs And 3 Icons 
    Namely, An OpenDrawer, A Search Icon And A Notification 
    Icon.''',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: StartScreen(
            firestore: firestore,
            functions: functions,
            auth: auth,
            storageReference: storageReference,
          ),
        ),
      );

      // Arrange

      // Arrange & Act
      final openDrawer = find.byIcon(Icons.menu);
      final notificationsIcon = find.byIcon(Icons.notifications_none);
      final searchIcon = find.byIcon(Icons.search);

      // Act & Asset
      var title = find.text(create);
      expect(title, findsNothing);
      title = find.text(fans);
      expect(title, findsNothing);
      title = find.text(network);
      expect(title, findsNothing);
      title = find.text(incorrectTitle);
      expect(title, findsNothing);
      title = find.text(forYou);
      expect(title, findsOne);

      // Asset
      expect(openDrawer, findsOne);
      expect(notificationsIcon, findsOne);
      expect(searchIcon, findsOne);

      expect(find.byType(TabBar), findsOne);
      expect(find.byType(Tab), findsExactly(4));
      expect(mineTab, findsOne);
      expect(publishTab, findsOne);
      expect(friendsTab, findsOne);
      expect(connectTab, findsOne);
    },
  );

  testWidgets(
    '''Given The App Bar Of The Start Screen, When A Tab 
    Is Clicked, The Current Title Should Change Accordingly.''',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: StartScreen(
            firestore: firestore,
            functions: functions,
            auth: auth,
            storageReference: storageReference,
          ),
        ),
      );

      // Act & Asset
      expect(find.text(forYou), findsOne);
      expect(find.text(create), findsNothing);
      expect(find.text(fans), findsNothing);
      expect(find.text(network), findsNothing);

      // Tap the publish tab bar.
      await tester.tap(publishTab);

      // Reflect the changes caused by clicking the publish tab.
      await tester.pump();

      expect(find.text(forYou), findsNothing);
      expect(find.text(create), findsOne);
      expect(find.text(fans), findsNothing);
      expect(find.text(network), findsNothing);

      // Tap the publish tab bar.
      await tester.tap(friendsTab);

      // Reflect the changes caused by clicking the friends tab.
      await tester.pump();

      expect(find.text(forYou), findsNothing);
      expect(find.text(create), findsNothing);
      expect(find.text(fans), findsOne);
      expect(find.text(network), findsNothing);

      // Tap the connect tab bar.
      await tester.tap(connectTab);

      // Reflect the changes caused by clicking the connect tab.
      await tester.pump();

      expect(find.text(forYou), findsNothing);
      expect(find.text(create), findsNothing);
      expect(find.text(fans), findsNothing);
      expect(find.text(network), findsOne);
    },
  );
}
