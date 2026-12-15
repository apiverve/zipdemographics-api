using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.ZIPDemographics
{
    /// <summary>
    /// Query options for the ZIP Demographics API
    /// </summary>
    public class ZIPDemographicsQueryOptions
    {
        /// <summary>
        /// 5-digit US ZIP code (ZIP+4 like 78701-1234 and ZIPs whose leading zero a spreadsheet dropped, like 2108, are accepted)
        /// </summary>
        [JsonProperty("zip")]
        public string Zip { get; set; }

        /// <summary>
        /// Include the extended profile: commute, broadband, health insurance, poverty, language, veterans, age bands, housing age and rent burden
        /// </summary>
        [JsonProperty("details")]
        public bool? Details { get; set; }
    }
}
