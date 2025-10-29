// Collection Name /supported_towns_or_institutions/{townOrInstitutionId}

import 'locations_utility.dart';
import 'town_or_institution.dart';

class SupportedTownOrInstitution {
  String townOrInstitutionNo;
  String cityFK;
  TownOrInstitution townOrInstitutionName;

  SupportedTownOrInstitution({
    this.townOrInstitutionNo = '2',
    this.cityFK = '1',
    this.townOrInstitutionName = TownOrInstitution.howardUKZN,
  });

  Map<String, dynamic> toJson() => {
    "townOrInstitutionNo": townOrInstitutionNo,
    "cityFK": cityFK,
    "townOrInstitutionName": LocationsUtility.townOrInstitutionAsString(
      townOrInstitutionName,
    ),
  };

  factory SupportedTownOrInstitution.fromJson(dynamic json) =>
      SupportedTownOrInstitution(
        townOrInstitutionNo: json['townOrInstitutionNo'],
        cityFK: json['cityFK'],
        townOrInstitutionName: LocationsUtility.toTownOrInstitution(
          json['townOrInstitutionName'],
        ),
      );

  @override
  String toString() {
    return LocationsUtility.townOrInstitutionAsString(townOrInstitutionName);
  }
}
