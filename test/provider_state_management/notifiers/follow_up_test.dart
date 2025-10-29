import 'package:alfood_dev/provider_state_management/model/dances/follow_up.dart';
import 'package:flutter_test/flutter_test.dart';

main() {
  late FollowUp followUp;
  late FollowUp followUp1;
  late FollowUp followUp2;
  late FollowUp followUp3;
  late FollowUp followUp4;
  late FollowUp followUp5;
  late FollowUp followUp6;
  late FollowUp followUp7;
  late FollowUp followUp8;
  late FollowUp followUp9;
  late FollowUp followUp10;
  late FollowUp followUp11;
  late FollowUp followUp12;
  late FollowUp followUp13;
  late FollowUp followUp14;
  late FollowUp followUp15;
  late FollowUp followUp16;
  late FollowUp followUp17;
  late FollowUp followUp18;
  late FollowUp followUp19;
  late FollowUp followUp20;
  late FollowUp followUp21;
  late FollowUp followUp22;
  late FollowUp followUp23;
  late FollowUp followUp24;

  String followUpId = 'abc';
  String viewableDanceFK = '123';
  String publishableDanceFK = '456';
  String trackURL = '../track.mp3';
  String trackName = 'I am on a mission';
  String trackArtists = 'Nas, J Cole, Drake';
  String videoToFollowURL = '../videos/recorded.mp4';
  String typeIPerformanceVideoURL = '/mayville/abc/type_1/video.mp4';
  Set<String> typeIPerformanceRecipients = {
    'recipient1',
    'recipient2',
    'recipient3',
  };
  String typeIIPerformanceVideoURL = '/mayville/abc/type_2/video.mp4';
  Set<String> typeIIPerformanceRecipients = {};

  // Execute Before All Tests.
  setUp(() {});

  // Execute After Each Test.
  tearDown(() {});

  // Execute Before Each Tests
  setUpAll(() {
    // Invlaid Object - followUpId is null.
    followUp1 = FollowUp(
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - followUpId is empty.
    followUp2 = FollowUp(
      followUpId: '',
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - viewableDanceFK is not the same as publishableDanceFK.
    followUp3 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: 'abc',
      publishableDanceFK: '123',
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - viewableDanceFK is null.
    followUp4 = FollowUp(
      followUpId: followUpId,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - viewableDanceFK is empty.
    followUp5 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: '',
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - publishableDanceFK is null.
    followUp6 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - publishableDanceFK is empty.
    followUp7 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: '',
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - trackURL is null.
    followUp8 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - trackURL is empty.
    followUp9 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: '',
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - trackName is null.
    followUp10 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - trackName is empty.
    followUp11 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: '',
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - trackArtists is null.
    followUp12 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - trackArtists is empty.
    followUp13 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: '',
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - videoToFollowURL is null.
    followUp14 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - videoToFollowURL is not in the right format.
    followUp15 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: 'unwanted format',
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIPerformanceVideoURL is null.
    followUp16 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIPerformanceVideoURL is in the right format.
    followUp17 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: 'some unwanted format',
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIPerformanceRecipients is null.
    followUp18 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIPerformanceRecipients is empty.
    followUp19 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: {},
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIIPerformanceVideoURL is null.
    followUp20 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIIPerformanceVideoURL is in the right format.
    followUp21 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: 'some wired format',
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );

    // Invlaid Object - typeIIPerformanceRecipients is null.
    followUp22 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
    );

    // Invlaid Object - typeIIPerformanceRecipients is non empty.
    followUp23 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: {'recipient_abc'},
    );

    // Invlaid Object - dateCreated is given.
    followUp24 = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
      dateCreated: DateTime.now(),
    );

    // Valid Object- The only valid follow up object.
    followUp = FollowUp(
      followUpId: followUpId,
      viewableDanceFK: viewableDanceFK,
      publishableDanceFK: publishableDanceFK,
      trackURL: trackURL,
      trackName: trackName,
      trackArtists: trackArtists,
      videoToFollowURL: videoToFollowURL,
      typeIPerformanceVideoURL: typeIPerformanceVideoURL,
      typeIPerformanceRecipients: typeIPerformanceRecipients,
      typeIIPerformanceVideoURL: typeIIPerformanceVideoURL,
      typeIIPerformanceRecipients: typeIIPerformanceRecipients,
    );
  });

  // Execute After All Tests.
  tearDownAll(() {});

  group('Follow Up CRUD', () {
    // All Cases Where Fields That Should Not Be Null Are.
    group(
      'Create Follow Up {readyToSave} - [Unacceptable Data] Atleast One Field Is Null',
      () {
        // Object - followUp1
        test(
          'Given followUpId Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp1.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp4
        test(
          'Given viewableDanceFK Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp4.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp6
        test(
          'Given publishableDanceFK Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp6.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp8
        test(
          'Given trackURL Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp8.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );
        // Object - followUp10
        test(
          'Given trackName Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp10.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp12
        test(
          'Given trackArtists Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp12.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp14
        test(
          'Given videoToFollowURL Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp14.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp16
        test(
          'Given typeIPerformanceVideoURL Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp16.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp18
        test(
          'Given typeIPerformanceRecipients Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp18.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp20
        test(
          'Given typeIIPerformanceVideoURL Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp20.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp22
        test(
          'Given typeIIPerformanceRecipients Of The Follow Up Object Is Null, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp22.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );
      },
    );

    // All Cases Where Fields That Should Not Be Empty Are.
    group(
      'Create Follow Up {readyToSave} - [Unacceptable Data] A Field Which Should Not Be Empty Is.',
      () {
        // Object - followUp2
        test(
          'Given followUpId Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp2.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp5
        test(
          'Given viewableDanceFK Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp5.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp7
        test(
          'Given publishableDanceFK Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp7.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp9
        test(
          'Given trackURL Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp9.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );
        // Object - followUp11
        test(
          'Given trackName Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp11.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp13
        test(
          'Given trackArtists Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp13.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );

        // Object - followUp19
        test(
          'Given videoToFollowURL Of The Follow Up Object Is Empty, When readyToSave Is Called, It Should Return False',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp19.readyToSave();

            // Asset
            expect(readyToSave, false);
          },
        );
      },
    );

    // All Cases Where All Fields Have Acceptable, But Neccessarily Valid Data.
    group(
      'Create Follow Up {readyToSave} - [Acceptable Data] All Fields Have Acceptable Values But Not Neccessarily Valid.',
      () {
        // Object - followUp3
        test(
          'Given viewableDanceFK Is Not The Same As publishableDanceFK, When readyToSave Is Called, It Should Return True',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp3.readyToSave();

            // Asset
            expect(readyToSave, true);
          },
        );

        // Object - followUp15
        test(
          'Given videoToFollowURL Is Not In The Right Format, When readyToSave Is Called, It Should Return True',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp15.readyToSave();

            // Asset
            expect(readyToSave, true);
          },
        );

        // Object - followUp17
        test(
          'Given typeIPerformanceVideoURL Is Not In The Right Format, When readyToSave Is Called, It Should Return True',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp17.readyToSave();

            // Asset
            expect(readyToSave, true);
          },
        );

        // Object - followUp21
        test(
          'Given typeIIPerformanceRecipients Is Non Empty, When readyToSave Is Called, It Should Return True',
          () {
            // Arrange

            // Act
            bool readyToSave = followUp21.readyToSave();

            // Asset
            expect(readyToSave, true);
          },
        );
      },
    );
  });
}
