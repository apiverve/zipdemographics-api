/// Response models for the ZIP Demographics API.

/// API Response wrapper.
class ZipdemographicsResponse {
  final String status;
  final dynamic error;
  final ZipdemographicsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  ZipdemographicsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory ZipdemographicsResponse.fromJson(Map<String, dynamic> json) => ZipdemographicsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? ZipdemographicsData.fromJson(json['data']) : null,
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

/// Response data for the ZIP Demographics API.

class ZipdemographicsData {
  String? zip;
  String? name;
  String? city;
  String? state;
  String? stateCode;
  String? county;
  String? countyFips;
  num? acsYear;
  ZipdemographicsDataPopulation? population;
  ZipdemographicsDataIncome? income;
  ZipdemographicsDataHousing? housing;
  ZipdemographicsDataEducation? education;
  ZipdemographicsDataEmployment? employment;
  ZipdemographicsDataRace? race;
  ZipdemographicsDataFormatted? formatted;
  ZipdemographicsDataDetails? details;

  ZipdemographicsData({
    this.zip,
    this.name,
    this.city,
    this.state,
    this.stateCode,
    this.county,
    this.countyFips,
    this.acsYear,
    this.population,
    this.income,
    this.housing,
    this.education,
    this.employment,
    this.race,
    this.formatted,
    this.details,
  });

  factory ZipdemographicsData.fromJson(Map<String, dynamic> json) => ZipdemographicsData(
      zip: json['zip'],
      name: json['name'],
      city: json['city'],
      state: json['state'],
      stateCode: json['stateCode'],
      county: json['county'],
      countyFips: json['countyFips'],
      acsYear: json['acsYear'],
      population: json['population'] != null ? ZipdemographicsDataPopulation.fromJson(json['population']) : null,
      income: json['income'] != null ? ZipdemographicsDataIncome.fromJson(json['income']) : null,
      housing: json['housing'] != null ? ZipdemographicsDataHousing.fromJson(json['housing']) : null,
      education: json['education'] != null ? ZipdemographicsDataEducation.fromJson(json['education']) : null,
      employment: json['employment'] != null ? ZipdemographicsDataEmployment.fromJson(json['employment']) : null,
      race: json['race'] != null ? ZipdemographicsDataRace.fromJson(json['race']) : null,
      formatted: json['formatted'] != null ? ZipdemographicsDataFormatted.fromJson(json['formatted']) : null,
      details: json['details'] != null ? ZipdemographicsDataDetails.fromJson(json['details']) : null,
    );
}

class ZipdemographicsDataPopulation {
  num? total;
  num? male;
  num? female;
  num? medianAge;

  ZipdemographicsDataPopulation({
    this.total,
    this.male,
    this.female,
    this.medianAge,
  });

  factory ZipdemographicsDataPopulation.fromJson(Map<String, dynamic> json) => ZipdemographicsDataPopulation(
      total: json['total'],
      male: json['male'],
      female: json['female'],
      medianAge: json['medianAge'],
    );
}

class ZipdemographicsDataIncome {
  num? medianHousehold;
  num? perCapita;
  bool? medianHouseholdTopCoded;

  ZipdemographicsDataIncome({
    this.medianHousehold,
    this.perCapita,
    this.medianHouseholdTopCoded,
  });

  factory ZipdemographicsDataIncome.fromJson(Map<String, dynamic> json) => ZipdemographicsDataIncome(
      medianHousehold: json['medianHousehold'],
      perCapita: json['perCapita'],
      medianHouseholdTopCoded: json['medianHouseholdTopCoded'],
    );
}

class ZipdemographicsDataHousing {
  num? medianHomeValue;
  num? medianRent;
  num? totalUnits;
  num? occupiedUnits;
  num? vacantUnits;
  num? ownerOccupied;
  num? renterOccupied;
  num? homeOwnershipRate;
  bool? medianHomeValueTopCoded;
  bool? medianRentTopCoded;
  num? averageHouseholdSize;

  ZipdemographicsDataHousing({
    this.medianHomeValue,
    this.medianRent,
    this.totalUnits,
    this.occupiedUnits,
    this.vacantUnits,
    this.ownerOccupied,
    this.renterOccupied,
    this.homeOwnershipRate,
    this.medianHomeValueTopCoded,
    this.medianRentTopCoded,
    this.averageHouseholdSize,
  });

  factory ZipdemographicsDataHousing.fromJson(Map<String, dynamic> json) => ZipdemographicsDataHousing(
      medianHomeValue: json['medianHomeValue'],
      medianRent: json['medianRent'],
      totalUnits: json['totalUnits'],
      occupiedUnits: json['occupiedUnits'],
      vacantUnits: json['vacantUnits'],
      ownerOccupied: json['ownerOccupied'],
      renterOccupied: json['renterOccupied'],
      homeOwnershipRate: json['homeOwnershipRate'],
      medianHomeValueTopCoded: json['medianHomeValueTopCoded'],
      medianRentTopCoded: json['medianRentTopCoded'],
      averageHouseholdSize: json['averageHouseholdSize'],
    );
}

class ZipdemographicsDataEducation {
  num? collegeEducatedPct;
  num? bachelors;
  num? masters;
  num? professional;
  num? doctorate;

  ZipdemographicsDataEducation({
    this.collegeEducatedPct,
    this.bachelors,
    this.masters,
    this.professional,
    this.doctorate,
  });

  factory ZipdemographicsDataEducation.fromJson(Map<String, dynamic> json) => ZipdemographicsDataEducation(
      collegeEducatedPct: json['collegeEducatedPct'],
      bachelors: json['bachelors'],
      masters: json['masters'],
      professional: json['professional'],
      doctorate: json['doctorate'],
    );
}

class ZipdemographicsDataEmployment {
  num? laborForce;
  num? unemployed;
  num? unemploymentRate;

  ZipdemographicsDataEmployment({
    this.laborForce,
    this.unemployed,
    this.unemploymentRate,
  });

  factory ZipdemographicsDataEmployment.fromJson(Map<String, dynamic> json) => ZipdemographicsDataEmployment(
      laborForce: json['laborForce'],
      unemployed: json['unemployed'],
      unemploymentRate: json['unemploymentRate'],
    );
}

class ZipdemographicsDataRace {
  ZipdemographicsDataRaceWhite? white;
  ZipdemographicsDataRaceBlack? black;
  ZipdemographicsDataRaceAsian? asian;
  ZipdemographicsDataRaceHispanic? hispanic;

  ZipdemographicsDataRace({
    this.white,
    this.black,
    this.asian,
    this.hispanic,
  });

  factory ZipdemographicsDataRace.fromJson(Map<String, dynamic> json) => ZipdemographicsDataRace(
      white: json['white'] != null ? ZipdemographicsDataRaceWhite.fromJson(json['white']) : null,
      black: json['black'] != null ? ZipdemographicsDataRaceBlack.fromJson(json['black']) : null,
      asian: json['asian'] != null ? ZipdemographicsDataRaceAsian.fromJson(json['asian']) : null,
      hispanic: json['hispanic'] != null ? ZipdemographicsDataRaceHispanic.fromJson(json['hispanic']) : null,
    );
}

class ZipdemographicsDataRaceWhite {
  num? count;
  num? percent;

  ZipdemographicsDataRaceWhite({
    this.count,
    this.percent,
  });

  factory ZipdemographicsDataRaceWhite.fromJson(Map<String, dynamic> json) => ZipdemographicsDataRaceWhite(
      count: json['count'],
      percent: json['percent'],
    );
}

class ZipdemographicsDataRaceBlack {
  num? count;
  num? percent;

  ZipdemographicsDataRaceBlack({
    this.count,
    this.percent,
  });

  factory ZipdemographicsDataRaceBlack.fromJson(Map<String, dynamic> json) => ZipdemographicsDataRaceBlack(
      count: json['count'],
      percent: json['percent'],
    );
}

class ZipdemographicsDataRaceAsian {
  num? count;
  num? percent;

  ZipdemographicsDataRaceAsian({
    this.count,
    this.percent,
  });

  factory ZipdemographicsDataRaceAsian.fromJson(Map<String, dynamic> json) => ZipdemographicsDataRaceAsian(
      count: json['count'],
      percent: json['percent'],
    );
}

class ZipdemographicsDataRaceHispanic {
  num? count;
  num? percent;

  ZipdemographicsDataRaceHispanic({
    this.count,
    this.percent,
  });

  factory ZipdemographicsDataRaceHispanic.fromJson(Map<String, dynamic> json) => ZipdemographicsDataRaceHispanic(
      count: json['count'],
      percent: json['percent'],
    );
}

class ZipdemographicsDataFormatted {
  String? medianHouseholdIncome;
  String? perCapitaIncome;
  String? medianHomeValue;
  String? medianRent;

  ZipdemographicsDataFormatted({
    this.medianHouseholdIncome,
    this.perCapitaIncome,
    this.medianHomeValue,
    this.medianRent,
  });

  factory ZipdemographicsDataFormatted.fromJson(Map<String, dynamic> json) => ZipdemographicsDataFormatted(
      medianHouseholdIncome: json['medianHouseholdIncome'],
      perCapitaIncome: json['perCapitaIncome'],
      medianHomeValue: json['medianHomeValue'],
      medianRent: json['medianRent'],
    );
}

class ZipdemographicsDataDetails {
  num? households;
  ZipdemographicsDataDetailsAge? age;
  ZipdemographicsDataDetailsCommute? commute;
  num? broadbandPct;
  num? healthInsuredPct;
  num? povertyRate;
  num? otherLanguagePct;
  num? veteranPct;
  num? giniIndex;
  num? medianYearBuilt;
  num? rentBurdenPct;

  ZipdemographicsDataDetails({
    this.households,
    this.age,
    this.commute,
    this.broadbandPct,
    this.healthInsuredPct,
    this.povertyRate,
    this.otherLanguagePct,
    this.veteranPct,
    this.giniIndex,
    this.medianYearBuilt,
    this.rentBurdenPct,
  });

  factory ZipdemographicsDataDetails.fromJson(Map<String, dynamic> json) => ZipdemographicsDataDetails(
      households: json['households'],
      age: json['age'] != null ? ZipdemographicsDataDetailsAge.fromJson(json['age']) : null,
      commute: json['commute'] != null ? ZipdemographicsDataDetailsCommute.fromJson(json['commute']) : null,
      broadbandPct: json['broadbandPct'],
      healthInsuredPct: json['healthInsuredPct'],
      povertyRate: json['povertyRate'],
      otherLanguagePct: json['otherLanguagePct'],
      veteranPct: json['veteranPct'],
      giniIndex: json['giniIndex'],
      medianYearBuilt: json['medianYearBuilt'],
      rentBurdenPct: json['rentBurdenPct'],
    );
}

class ZipdemographicsDataDetailsAge {
  num? under18Pct;
  num? over65Pct;

  ZipdemographicsDataDetailsAge({
    this.under18Pct,
    this.over65Pct,
  });

  factory ZipdemographicsDataDetailsAge.fromJson(Map<String, dynamic> json) => ZipdemographicsDataDetailsAge(
      under18Pct: json['under18Pct'],
      over65Pct: json['over65Pct'],
    );
}

class ZipdemographicsDataDetailsCommute {
  num? meanMinutes;
  num? driveAlonePct;
  num? publicTransitPct;
  num? walkedPct;
  num? workFromHomePct;

  ZipdemographicsDataDetailsCommute({
    this.meanMinutes,
    this.driveAlonePct,
    this.publicTransitPct,
    this.walkedPct,
    this.workFromHomePct,
  });

  factory ZipdemographicsDataDetailsCommute.fromJson(Map<String, dynamic> json) => ZipdemographicsDataDetailsCommute(
      meanMinutes: json['meanMinutes'],
      driveAlonePct: json['driveAlonePct'],
      publicTransitPct: json['publicTransitPct'],
      walkedPct: json['walkedPct'],
      workFromHomePct: json['workFromHomePct'],
    );
}

class ZipdemographicsRequest {
  String zip;
  bool? details;

  ZipdemographicsRequest({
    required this.zip,
    this.details,
  });

  Map<String, dynamic> toJson() => {
      'zip': zip,
      if (details != null) 'details': details,
    };
}
