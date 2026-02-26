/*******************************************************************************************
 *  DATE        VERSION     CODER      REMARKS
 *  ----------  ---------   ---------  -----------------------------------------------------
 *  2025-07-17  1.0         Darshan    Initial version of marker data class
 *  2025-07-17  1.1         Darshan    Added ToString() override for debugging
 *******************************************************************************************/


using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DHOBI_LAB_02
{
    // Used for rendering heatmap intensity values on Google Maps.
    public class The_Marker
    {
        public double Lat { get; set; }
        public double Long { get; set; }
        public double Weight { get; set; }

        // Constructor to initialize a marker with lat/lng/weight
        public The_Marker(double lat, double lng, double weight)
        {
            Lat = lat;
            Long = lng;
            Weight = weight;
        }

        public override string ToString()
        {
            return $"Lat: {Lat}, Long: {Long}, Weight: {Weight}";
        }

    }
}