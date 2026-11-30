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
  num? acsYear;
  ZipdemographicsDataPopulation? population;
  ZipdemographicsDataIncome? income;
  ZipdemographicsDataHousing? housing;
  ZipdemographicsDataEducation? education;
  ZipdemographicsDataEmployment? employment;
  ZipdemographicsDataRace? race;
  ZipdemographicsDataFormatted? formatted;

  ZipdemographicsData({
    this.zip,
    this.name,
    this.acsYear,
    this.population,
    this.income,
    this.housing,
    this.education,
    this.employment,
    this.race,
    this.formatted,
  });

  factory ZipdemographicsData.fromJson(Map<String, dynamic> json) => ZipdemographicsData(
      zip: json['zip'],
      name: json['name'],
      acsYear: json['acsYear'],
      population: json['population'] != null ? ZipdemographicsDataPopulation.fromJson(json['population']) : null,
      income: json['income'] != null ? ZipdemographicsDataIncome.fromJson(json['income']) : null,
      housing: json['housing'] != null ? ZipdemographicsDataHousing.fromJson(json['housing']) : null,
      education: json['education'] != null ? ZipdemographicsDataEducation.fromJson(json['education']) : null,
      employment: json['employment'] != null ? ZipdemographicsDataEmployment.fromJson(json['employment']) : null,
      race: json['race'] != null ? ZipdemographicsDataRace.fromJson(json['race']) : null,
      formatted: json['formatted'] != null ? ZipdemographicsDataFormatted.fromJson(json['formatted']) : null,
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

  ZipdemographicsDataIncome({
    this.medianHousehold,
    this.perCapita,
  });

  factory ZipdemographicsDataIncome.fromJson(Map<String, dynamic> json) => ZipdemographicsDataIncome(
      medianHousehold: json['medianHousehold'],
      perCapita: json['perCapita'],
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

  ZipdemographicsDataHousing({
    this.medianHomeValue,
    this.medianRent,
    this.totalUnits,
    this.occupiedUnits,
    this.vacantUnits,
    this.ownerOccupied,
    this.renterOccupied,
    this.homeOwnershipRate,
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

class ZipdemographicsRequest {
  String zip;

  ZipdemographicsRequest({
    required this.zip,
  });

  Map<String, dynamic> toJson() => {
      'zip': zip,
    };
}
