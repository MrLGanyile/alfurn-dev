import 'package:alfood_dev/provider_state_management/notifiers/friends_notifier.dart';
import 'package:alfood_dev/provider_state_management/services/friends_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:provider/provider.dart';

import '../notifiers/tracks_change_notifier.dart';
import '../services/dance_service.dart';
import '../services/track_service.dart';
import 'connect_widget.dart';
import 'friends_widget.dart';
import 'globals.dart';

import 'package:flutter/material.dart';

import '../../main.dart';
import 'mine_widget.dart';
import 'publish_widget.dart';

class StartScreen extends StatefulWidget {
  final FirebaseFirestore firestore;
  final FirebaseFunctions functions;
  final FirebaseAuth auth;
  final Reference storageReference;
  const StartScreen({
    super.key,
    required this.firestore,
    required this.functions,
    required this.auth,
    required this.storageReference,
  });

  @override
  StartScreenState createState() => StartScreenState();
}

class StartScreenState extends State<StartScreen>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  double listTilesFontSize = 15;
  double listTilesIconSize = 30;
  List<String> titles = ['For You', 'Create', 'Fans', 'Network'];

  late DanceService danceService = DanceService();
  late FriendsService friendsService;

  void updateCurrentIndex(int index) {
    setState(() => currentIndex = index);
  }

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    danceService = DanceService();
    friendsService = FriendsService(
      firestore: widget.firestore,
      storageReference: widget.storageReference,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    floatingActionButton: currentIndex != 2
        ? const SizedBox.shrink()
        : FloatingActionButton(
            onPressed: (() {}),
            backgroundColor: MyApplication.attractiveColor1,
            child: const Icon(Icons.add),
          ),
    backgroundColor: MyApplication.scaffoldColor,
    appBar: AppBar(
      backgroundColor: MyApplication.scaffoldColor,
      leading: Builder(
        builder: (context) {
          return IconButton(
            icon: const Icon(Icons.menu),
            iconSize: blueIconsSize,
            color: MyApplication.logoColor2,
            onPressed: (() {
              Scaffold.of(context).openDrawer();
            }),
          );
        },
      ),
      title: Text(
        titles[currentIndex],
        style: TextStyle(
          fontSize: MyApplication.infoTextFontSize,
          color: MyApplication.attractiveColor1,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevation: 0,
      centerTitle: true,
      actions: [
        // Not Needed
        IconButton(
          icon: const Icon(Icons.search),
          iconSize: blueIconsSize,
          color: MyApplication.logoColor2,
          onPressed: (() {}),
        ),
        IconButton(
          icon: const Icon(Icons.notifications_none),
          iconSize: blueIconsSize,
          color: MyApplication.logoColor2,
          onPressed: (() {}),
        ),
      ],
      bottom: TabBar(
        onTap: updateCurrentIndex,
        labelColor: MyApplication.logoColor1,
        controller: _tabController,
        indicatorColor: MyApplication.logoColor2,
        indicatorWeight: 5,
        //dividerHeight: 0,
        indicatorPadding: const EdgeInsets.only(bottom: 8),
        tabs: [
          Tab(
            key: Key("Mine Tab"),
            icon: Icon(Icons.home, color: MyApplication.attractiveColor1),
            text: 'Mine',
          ),
          Tab(
            key: Key("Publish Tab"),
            icon: Icon(
              Icons.local_drink,
              color: MyApplication.attractiveColor1,
            ),
            text: 'Publish',
          ),
          Tab(
            key: Key("Friends Tab"),
            icon: Icon(Icons.group, color: MyApplication.attractiveColor1),
            text: 'Friends',
          ),
          Tab(
            key: Key("Connect Tab"),
            icon: Icon(Icons.post_add, color: MyApplication.attractiveColor1),
            text: 'Connect',
          ),
        ],
      ),
    ),
    body: SafeArea(
      child: Container(
        decoration: BoxDecoration(color: MyApplication.scaffoldColor),
        child: TabBarView(
          controller: _tabController,
          children: [
            StreamProvider(
              create: (_) => danceService.getViewableDances(),
              initialData: [],
              child: MineWidget(),
            ),

            ChangeNotifierProvider(
              create: (_) => TracksChangeNotifier(TrackService()),
              child: PublishWidget(),
            ),
            StreamProvider(
              create: (_) => friendsService.getOnlineFriends(),
              initialData: [],
              child: FriendsWidget(),
            ),
            ChangeNotifierProvider(
              create: (_) => FriendsNotifier(friendsService: friendsService),
              child: ConnectWidget(),
            ),
          ],
        ),
      ),
    ),
  );
}
