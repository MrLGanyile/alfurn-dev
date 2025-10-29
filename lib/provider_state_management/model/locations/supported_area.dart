// Collection Name /supported_areas/{supportedAreaId}
// Branch : lsupported_locations_resources_crud ->  create_supported_locations_front_end

import 'locations_utility.dart';
import 'section_name.dart';

class SupportedArea implements Comparable<SupportedArea> {
  String areaNo;
  String townOrInstitutionFK;
  SectionName sectionName;

  SupportedArea({
    required this.areaNo,
    required this.townOrInstitutionFK,
    required this.sectionName,
  });

  Map<String, dynamic> toJson() => {
    "areaNo": areaNo,
    "townOrInstitutionFK": townOrInstitutionFK,
    "areaName": LocationsUtility.asString(sectionName),
  };

  factory SupportedArea.fromJson(dynamic json) => SupportedArea(
    areaNo: json['areaNo'],
    townOrInstitutionFK: json['townOrInstitutionFK'],
    sectionName: LocationsUtility.toSectionName(json['areaName']),
  );

  @override
  String toString() {
    return LocationsUtility.asString(sectionName);
  }

  @override
  int compareTo(SupportedArea other) {
    String thisTownOrInstitution = LocationsUtility.townOrInstitutionAsString(
      LocationsUtility.toSupportedTownOrInstitution(
        sectionName,
      ).townOrInstitutionName,
    );
    String otherTownOrInstitution = LocationsUtility.townOrInstitutionAsString(
      LocationsUtility.toSupportedTownOrInstitution(
        other.sectionName,
      ).townOrInstitutionName,
    );
    return thisTownOrInstitution.compareTo(otherTownOrInstitution);
  }
}
