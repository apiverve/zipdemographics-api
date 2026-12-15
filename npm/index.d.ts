declare module '@apiverve/zipdemographics' {
  export interface zipdemographicsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface zipdemographicsResponse {
    status: string;
    error: string | null;
    data: ZIPDemographicsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface ZIPDemographicsData {
      zip:        null | string;
      name:       null | string;
      city:       null | string;
      state:      null | string;
      stateCode:  null | string;
      county:     null | string;
      countyFIPS: null | string;
      acsYear:    number | null;
      population: Population;
      income:     Income;
      housing:    Housing;
      education:  Education;
      employment: Employment;
      race:       Race;
      formatted:  Formatted;
      details:    Details;
  }
  
  interface Details {
      households:       number | null;
      age:              Age;
      commute:          Commute;
      broadbandPct:     number | null;
      healthInsuredPct: number | null;
      povertyRate:      number | null;
      otherLanguagePct: number | null;
      veteranPct:       number | null;
      giniIndex:        number | null;
      medianYearBuilt:  number | null;
      rentBurdenPct:    number | null;
  }
  
  interface Age {
      under18Pct: number | null;
      over65Pct:  number | null;
  }
  
  interface Commute {
      meanMinutes:      number | null;
      driveAlonePct:    number | null;
      publicTransitPct: number | null;
      walkedPct:        number | null;
      workFromHomePct:  number | null;
  }
  
  interface Education {
      collegeEducatedPct: number | null;
      bachelors:          number | null;
      masters:            number | null;
      professional:       number | null;
      doctorate:          number | null;
  }
  
  interface Employment {
      laborForce:       number | null;
      unemployed:       number | null;
      unemploymentRate: number | null;
  }
  
  interface Formatted {
      medianHouseholdIncome: null | string;
      perCapitaIncome:       null | string;
      medianHomeValue:       null | string;
      medianRent:            null | string;
  }
  
  interface Housing {
      medianHomeValue:         number | null;
      medianRent:              number | null;
      totalUnits:              number | null;
      occupiedUnits:           number | null;
      vacantUnits:             number | null;
      ownerOccupied:           number | null;
      renterOccupied:          number | null;
      homeOwnershipRate:       number | null;
      medianHomeValueTopCoded: boolean | null;
      medianRentTopCoded:      boolean | null;
      averageHouseholdSize:    number | null;
  }
  
  interface Income {
      medianHousehold:         number | null;
      perCapita:               number | null;
      medianHouseholdTopCoded: boolean | null;
  }
  
  interface Population {
      total:     number | null;
      male:      number | null;
      female:    number | null;
      medianAge: number | null;
  }
  
  interface Race {
      white:    Asian;
      black:    Asian;
      asian:    Asian;
      hispanic: Asian;
  }
  
  interface Asian {
      count:   number | null;
      percent: number | null;
  }

  export default class zipdemographicsWrapper {
    constructor(options: zipdemographicsOptions);

    execute(callback: (error: any, data: zipdemographicsResponse | null) => void): Promise<zipdemographicsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: zipdemographicsResponse | null) => void): Promise<zipdemographicsResponse>;
    execute(query?: Record<string, any>): Promise<zipdemographicsResponse>;
  }
}
