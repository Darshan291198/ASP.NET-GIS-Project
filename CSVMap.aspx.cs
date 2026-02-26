/*******************************************************************************************
 *  DATE        VERSION     CODER            REMARKS-->
  2025-07-18      1.0       Darshan         Initial structure created for CSV to map interface
  2025-07-18      1.1       Darshan         Added CSV import logic using OmniDataImporter class 
  2025-07-19      2.1       Darshan         Enabled WebMethod for heatmap rendering
 *******************************************************************************************/


using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DHOBI_LAB_02
{
    public partial class CSVMap : System.Web.UI.Page
    {
        public static List<The_Marker> TheModel = new List<The_Marker>();
        public static OmniDataImporter importer = new OmniDataImporter();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Resolve file path relative to server and read markers from CSV

                string filePath = Server.MapPath("~/csv/SacramentocrimeJanuary2006.csv");
                TheModel = importer.ReadFile(filePath);
            }
        }

        [WebMethod]
        public static List<The_Marker> PutTheCSVOnTheMap()
        {
            //return imported data

            string filePath = HttpContext.Current.Server.MapPath("~/csv/SacramentocrimeJanuary2006.csv");
            OmniDataImporter importer = new OmniDataImporter();
            return importer.ReadFile(filePath);
        }

    }
}
