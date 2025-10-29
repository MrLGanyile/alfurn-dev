import 'package:flutter/material.dart';

import '../model/dances/viewable_dance.dart' show ViewableDance;

class ViewableDanceWidget extends StatelessWidget {
  ViewableDance dance;
  ViewableDanceWidget({required this.dance});
  @override
  Widget build(BuildContext context) =>
      Center(child: Text('Viewable Dance Widget'));
}
