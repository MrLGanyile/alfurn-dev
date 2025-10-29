import 'package:alfood_dev/provider_state_management/services/dance_service.dart';
import 'package:flutter/material.dart';

import '../../main.dart';
import '../model/dances/viewable_dance.dart';
import 'globals.dart';

class MineWidget extends StatelessWidget {
  MineWidget({super.key});

  late Stream<List<ViewableDance>> viewableDancesStream = DanceService()
      .getViewableDances();

  @override
  Widget build(BuildContext context) => Container(
    height: 300,
    decoration: BoxDecoration(
      color: MyApplication.scaffoldColor,
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
    ),
    child: getCircularProgressBar(),
  );
}
