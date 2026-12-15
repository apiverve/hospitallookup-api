/// Response models for the Hospital Lookup API.

/// API Response wrapper.
class HospitallookupResponse {
  final String status;
  final dynamic error;
  final HospitallookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  HospitallookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory HospitallookupResponse.fromJson(Map<String, dynamic> json) => HospitallookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? HospitallookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Hospital Lookup API.

class HospitallookupData {
  num? count;
  num? totalMatches;
  List<HospitallookupDataHospitalsItem>? hospitals;

  HospitallookupData({
    this.count,
    this.totalMatches,
    this.hospitals,
  });

  factory HospitallookupData.fromJson(Map<String, dynamic> json) => HospitallookupData(
      count: json['count'],
      totalMatches: json['totalMatches'],
      hospitals: (json['hospitals'] as List?)?.map((e) => HospitallookupDataHospitalsItem.fromJson(e)).toList(),
    );
}

class HospitallookupDataHospitalsItem {
  String? ccn;
  String? name;
  String? careType;
  String? address;
  String? city;
  String? state;
  String? zip;
  String? county;
  String? phone;
  String? ownership;
  bool? emergencyServices;
  bool? birthingFriendly;
  num? overallRating;
  String? fips;
  num? beds;
  num? certifiedBeds;
  String? medicareParticipationDate;
  String? certificationDate;
  String? urbanRural;
  bool? medicareActive;
  bool? listedOnCareCompare;
  String? areaCode;
  num? latitude;
  num? longitude;
  String? coordinatesSource;
  String? timezone;

  HospitallookupDataHospitalsItem({
    this.ccn,
    this.name,
    this.careType,
    this.address,
    this.city,
    this.state,
    this.zip,
    this.county,
    this.phone,
    this.ownership,
    this.emergencyServices,
    this.birthingFriendly,
    this.overallRating,
    this.fips,
    this.beds,
    this.certifiedBeds,
    this.medicareParticipationDate,
    this.certificationDate,
    this.urbanRural,
    this.medicareActive,
    this.listedOnCareCompare,
    this.areaCode,
    this.latitude,
    this.longitude,
    this.coordinatesSource,
    this.timezone,
  });

  factory HospitallookupDataHospitalsItem.fromJson(Map<String, dynamic> json) => HospitallookupDataHospitalsItem(
      ccn: json['ccn'],
      name: json['name'],
      careType: json['careType'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      zip: json['zip'],
      county: json['county'],
      phone: json['phone'],
      ownership: json['ownership'],
      emergencyServices: json['emergencyServices'],
      birthingFriendly: json['birthingFriendly'],
      overallRating: json['overallRating'],
      fips: json['fips'],
      beds: json['beds'],
      certifiedBeds: json['certifiedBeds'],
      medicareParticipationDate: json['medicareParticipationDate'],
      certificationDate: json['certificationDate'],
      urbanRural: json['urbanRural'],
      medicareActive: json['medicareActive'],
      listedOnCareCompare: json['listedOnCareCompare'],
      areaCode: json['areaCode'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      coordinatesSource: json['coordinatesSource'],
      timezone: json['timezone'],
    );
}

class HospitallookupRequest {
  String? name;
  String? ccn;
  String? city;
  String? state;
  String? zip;
  double? latitude;
  double? longitude;
  double? radius;
  String? unit;
  String? type;
  bool? emergency;
  int? limit;

  HospitallookupRequest({
    this.name,
    this.ccn,
    this.city,
    this.state,
    this.zip,
    this.latitude,
    this.longitude,
    this.radius,
    this.unit,
    this.type,
    this.emergency,
    this.limit,
  });

  Map<String, dynamic> toJson() => {
      if (name != null) 'name': name,
      if (ccn != null) 'ccn': ccn,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      if (zip != null) 'zip': zip,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (radius != null) 'radius': radius,
      if (unit != null) 'unit': unit,
      if (type != null) 'type': type,
      if (emergency != null) 'emergency': emergency,
      if (limit != null) 'limit': limit,
    };
}
