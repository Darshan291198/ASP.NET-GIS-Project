/*******************************************************************************************
 *  DATE        VERSION     CODER      REMARKS
 *  ----------  ---------   ---------  ---------------------------------------------------
 *  2025-07-17  1.0         Darshan    Initial implementation for CSV parsing
 *  2025-07-18  1.1         Darshan    Added data validation and flexible CSV handling
 *******************************************************************************************/

using System.IO;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Globalization;

namespace DHOBI_LAB_02
{
    // Utility class for importing geospatial marker data from a CSV file.
    public class OmniDataImporter
    {
        // Reads a CSV file and returns a list of The_Marker objects.
        public List<The_Marker> ReadFile(string filePath)
        {
            var markers = new List<The_Marker>();
            var lines = File.ReadAllLines(filePath);

            for (int i = 1; i < lines.Length; i++) 
            {
                var parts = lines[i].Split(',');

               
                if (parts.Length >= 9 &&
                    double.TryParse(parts[7], out double lat) &&
                    double.TryParse(parts[8], out double lng) &&
                    double.TryParse(parts[6], out double weight))
                {
                    // Add a valid marker to the list
                    markers.Add(new The_Marker(lat, lng, weight));
                }
            }

            return markers;
        }
    }

}
