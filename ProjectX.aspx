<!--      DATE        VERSION     CODER            REMARKS-->
 <!--  2025-06-12       1.0       Darshan        Satrt Converting from js to aspx -->
 <!--  2025-06-13       1.1       Darshan         Completed with ProjectX map conversion     -->

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ProjectX.aspx.cs" Inherits="DHOBI_LAB_02.ProjectX" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <meta charset="UTF-8">

    <!-- Title of the Project Page -->

  <title>Project X - Ease Homelessness (DR.YZ)</title>
  <link rel="stylesheet" href="Dhobi.css">
  <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAX6haxPnf_GlOOJLMl4XX-_y9id7NBzh8&callback=initTorontoMap" async defer></script>
  <script src="Dhobi.js"></script>
</head>
<body>
    <!-- Start server-side form block -->

    <form id="form1" runat="server">
         <h2>Ease Homelessness (DR.YZ)</h2>
  <ul>
      <!-- Main site navigation menu -->

    <li><a href="Dhobi.aspx">HOME</a></li>
    <li><a href="BasicMap.aspx">Country Map</a></li>
    <li><a href="ProjectX.aspx">Project X</a></li>
       <li><a href="CSVMap.aspx">Heat Map</a></li>
  </ul>

  <div class="content-block">
    <h3>SafeAccess Navigator: Toronto, Ontario</h3>
    <p>This GIS-based web application displays recent crime incidents to identify high-risk zones, helping outreach teams and citizens find safe, accessible routes to shelters and food banks in the city of Toronto, Ontario.</p>

    <ul>
      <li><b>Search Nearby Resources:</b> Helps users find the nearest shelters and food banks.</li>
      <li><b>Crime Risk Overlay:</b> Highlights dangerous zones based on incident locations.</li>
      <li><b>Danger Alerts:</b> Warns users if they approach high-crime areas.</li>
      <li><b>Safe Route Suggestions:</b> Routes users along paths with fewer or no recent incidents.</li>
      <li><b>Incident Log Submission:</b> Users can anonymously report safety concerns.</li>
    </ul>

    <p>The map below displays 10 recent crime markers to simulate crime density and its impact on safe navigation.</p>

    <div id="ProjectMap"></div>

    
  </div>

  <footer>
     2025 Darshan Dhobi | Project X - Ease Homelessness
  </footer>
    </form>
</body>
</html>
