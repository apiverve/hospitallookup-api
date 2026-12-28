using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.HospitalLookup
{
    /// <summary>
    /// Query options for the Hospital Lookup API
    /// </summary>
    public class HospitalLookupQueryOptions
    {
        /// <summary>
        /// Hospital name or words from it
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// Six-character CMS Certification Number
        /// </summary>
        [JsonProperty("ccn")]
        public string Ccn { get; set; }

        /// <summary>
        /// City
        /// </summary>
        [JsonProperty("city")]
        public string City { get; set; }

        /// <summary>
        /// Two-letter state
        /// </summary>
        [JsonProperty("state")]
        public string State { get; set; }

        /// <summary>
        /// Five-digit ZIP code
        /// </summary>
        [JsonProperty("zip")]
        public string Zip { get; set; }

        /// <summary>
        /// Latitude of the point to search around (with longitude)
        /// </summary>
        [JsonProperty("latitude")]
        public double? Latitude { get; set; }

        /// <summary>
        /// Longitude of the point to search around (with latitude)
        /// </summary>
        [JsonProperty("longitude")]
        public double? Longitude { get; set; }

        /// <summary>
        /// Search radius around the point; defaults to 15 miles or 25 km, capped at 250 km
        /// </summary>
        [JsonProperty("radius")]
        public double? Radius { get; set; }

        /// <summary>
        /// Unit for radius and distance
        /// </summary>
        [JsonProperty("unit")]
        public string Unit { get; set; }

        /// <summary>
        /// Hospital type contains this text, e.g. critical access, psychiatric, childrens
        /// </summary>
        [JsonProperty("type")]
        public string Type { get; set; }

        /// <summary>
        /// Only hospitals that do (true) or do not (false) provide emergency services
        /// </summary>
        [JsonProperty("emergency")]
        public bool? Emergency { get; set; }

        /// <summary>
        /// Maximum hospitals to return (1-50); free plans get up to 5
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
