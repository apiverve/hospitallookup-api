declare module '@apiverve/hospitallookup' {
  export interface hospitallookupOptions {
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

  export interface hospitallookupResponse {
    status: string;
    error: string | null;
    data: HospitalLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface HospitalLookupData {
      count:        number | null;
      totalMatches: number | null;
      hospitals:    Hospital[];
  }
  
  interface Hospital {
      ccn:                       null | string;
      name:                      null | string;
      careType:                  null | string;
      address:                   null | string;
      city:                      null | string;
      state:                     null | string;
      zip:                       null | string;
      county:                    null | string;
      phone:                     null | string;
      ownership:                 null | string;
      emergencyServices:         boolean | null;
      birthingFriendly:          boolean | null;
      overallRating:             number | null;
      fips:                      null | string;
      beds:                      number | null;
      certifiedBeds:             number | null;
      medicareParticipationDate: Date | null;
      certificationDate:         Date | null;
      urbanRural:                null | string;
      medicareActive:            boolean | null;
      listedOnCareCompare:       boolean | null;
      areaCode:                  null | string;
      latitude:                  number | null;
      longitude:                 number | null;
      coordinatesSource:         null | string;
      timezone:                  null | string;
  }

  export default class hospitallookupWrapper {
    constructor(options: hospitallookupOptions);

    execute(callback: (error: any, data: hospitallookupResponse | null) => void): Promise<hospitallookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: hospitallookupResponse | null) => void): Promise<hospitallookupResponse>;
    execute(query?: Record<string, any>): Promise<hospitallookupResponse>;
  }
}
