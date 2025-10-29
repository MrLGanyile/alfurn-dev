import '../model/dances/publishable_dance.dart';
import '../model/dances/viewable_dance.dart';

class DanceService {
  Stream<List<ViewableDance>> getViewableDances() {
    return Stream.value([]);
  }

  Future<void> saveViewbaleDance(ViewableDance dance) async {}

  Future<void> savePublishableDance(PublishableDance dance) async {}
}
