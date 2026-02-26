////  DATE        VERSION     CODER            REMARKS
//2025-06 -13     1.0     Darshan        Start making class and object
//2025-06 -14     1.1     Darshan        solved errors and run succesfully

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DHOBI_LAB_02
{
    public partial class BasicMap : System.Web.UI.Page

    {
        protected String PinDataJson;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Creating a list of DHOBI objects to represent pins on the map
            // Each object holds latitude, longitude, and a message (description)
            var locations = new List<DHOBI>
{
new DHOBI(11.51, -15.35, "Bissau"),
new DHOBI(11.86390643407788, -15.584913049247126, "Palácio da República"),
new DHOBI(11.889307474368362, -15.65124667716932, "Osvaldo Vieira International Airport"),
new DHOBI(11.8947, -15.7904, "Prison of Bissau"),
new DHOBI(11.4529, -16.0000, "Bridge over Rio Mansôa"),
new DHOBI(11.5659, -15.3859, "Bridge on road to Safim"),
new DHOBI(11.8598, -15.5767, "Port of Bissau"),
new DHOBI(11.5151, -15.3448, "Hospital Nacional Simão Mendes"),
new DHOBI(11.8621, -15.5883, "Liceu Nacional Kwame N'Krumah"),
new DHOBI(11.5136, -15.3452, "Catedral de Nossa Senhora da Candelária"),
new DHOBI(11.8434, -15.5908, "Estádio 24 de Setembro"),
new DHOBI(11.8777, -15.8515, "Bandim Market"),
new DHOBI(11.2833, -15.8333, "Bubaque Island"),
new DHOBI(11.5137, -15.3443, "Amura Military Barracks"),
new DHOBI(11.864, -15.5919, "Police Station of Bissau"),
new DHOBI(12.4509, -16.1349, "Border with Senegal (São Domingos)"),
new DHOBI(14.7166, -17.4676, "Canada Embassy in Dakar (closest)"),
new DHOBI(11.82, -15.92, "Radio Difusão Nacional da Guiné-Bissau"),
new DHOBI(11.5134, -15.3441, "Amílcar Cabral Statue"),
new DHOBI(12.4048, -14.3000, "Northernmost point"),
new DHOBI(10.5518, -15.349, "Southernmost point"),
new DHOBI(12.2733, -13.3736, "Easternmost point"),
new DHOBI(12.208, -16.4247, "Westernmost point")

};
            // Convert the C# list into a JSON string so it can be used in JavaScript

            JavaScriptSerializer js = new JavaScriptSerializer();
            PinDataJson = js.Serialize(locations);
        }
        [System.Web.Services.WebMethod]
        public static List<The_Marker> PutTheCSVOnTheMap()
        {
            var importer = new OmniDataImporter();
            string path = HttpContext.Current.Server.MapPath("~/App_Data/SacramentocrimeJanuary2006.csv");
            return importer.ReadFile(path);
        }
    }
}