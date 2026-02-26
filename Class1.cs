using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DHOBI_LAB_02
{
    public class DHOBI
    {
        public double Lat { get; set; }
        public double Lng { get; set; }
        public string Message { get; set; }



        ///Function With my name which Holds Lat , long , And Message

        public DHOBI(double lat, double lng, string message)
        {
            Lat = lat;
            Lng = lng;
            Message = message;
        }
    }
}