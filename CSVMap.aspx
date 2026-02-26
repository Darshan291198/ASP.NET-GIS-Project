
<%-- 
*******************************************************************************************
 *  DATE        VERSION     CODER      REMARKS
 *  ----------  ---------   ---------  ---------------------------------------------------
 *  2025-07-18  1.0         Darshan    Initial map page with working Google Maps heatmap
 *  2025-07-18  1.2         Darshan    Final layout and heatmap loading from backend CSV
*******************************************************************************************
--%>


<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CSVMap.aspx.cs" Inherits="DHOBI_LAB_02.CSVMap" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">




<head runat="server">
    <meta charset="UTF-8">
    <title>Heatmap from CSV</title>
    <!-- Link to custom CSS file for styling -->
    <link rel="stylesheet" href="Dhobi.css">


  <!-- jQuery -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>


    <!--Load JS -->
    <script src="Dhobi.js"></script>


   

        <!--Load Google Maps API -->
    <script async
    src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAX6haxPnf_GlOOJLMl4XX-_y9id7NBzh8&libraries=visualization&callback=initCrimeMap">
</script>
</head>
<body>

    <form id="form1" runat="server">


        <h2>My Menu</h2>
        <ul>
            <li><a href="Dhobi.aspx">HOME</a></li>
            <li><a href="BasicMap.aspx">Country Map</a></li>
            <li><a href="ProjectX.aspx">Project X</a></li>
            <li><a href="CSVMap.aspx">Heat Map</a></li>
        </ul>
        <!-- Enables PageMethods in JS -->
        <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />

        <h2>Heatmap from CSV</h2>

        <!-- Google Map -->
        <div id="map" style="width: 100%; height: 600px;"></div>
    </form>
</body>
</html>
