<!--      DATE        VERSION     CODER            REMARKS-->
 <!--  2025-06-12       1.0       Darshan        Satrt Converting from js to aspx -->
 <!--  2025-06-13       1.1       Darshan         Completed with BasicMap         -->

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BasicMap.aspx.cs" Inherits="DHOBI_LAB_02.BasicMap" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
      <meta charset="UTF-8">
  <title>Guinea-Bissau Country Analysis</title>

  <link rel="stylesheet" href="Dhobi.css">

  
  <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAX6haxPnf_GlOOJLMl4XX-_y9id7NBzh8&callback=initMap" async defer></script>

  
  <script src="Dhobi.js"></script>
    <script type="text/javascript">
     var pins = <%= PinDataJson %>;
    </script>
</head>
<body>
    <form id="form1" runat="server">

  <!-- Navigation Menu between all 3 pages -->

        <h2>My Menu</h2>
  <ul>
    <li><a href="Dhobi.aspx">HOME</a></li>
    <li><a href="BasicMap.aspx">Country Map</a></li>
    <li><a href="ProjectX.aspx">Project X</a></li>
       <li><a href="CSVMap.aspx">Heat Map</a></li>


  </ul>

 <!-- Main Title of the Map Section -->

  <h2> Guinea-Bissau</h2>

  <div id="DHOBI"></div>
   <!-- Description -->
  <div class="content-block" id="CountryName">
    <h3>About Guinea-Bissau</h3>
    <p>
      Guinea-Bissau is a small West African country located on the Atlantic coast. It is bordered by Senegal to the north and Guinea to the south and east. The country’s population is around 2 million, and the capital city is Bissau. Formerly part of the Mali Empire and later a Portuguese colony, Guinea-Bissau declared independence in 1973. Despite political instability, it maintains a rich cultural heritage and biodiversity.
    </p>
    <p>
      The official language is Portuguese, although Crioulo and various indigenous African languages are widely spoken. Guinea-Bissau has a tropical climate and consists of coastal plains, mangroves, and an archipelago of islands known as the Bijagós, which is a UNESCO Biosphere Reserve.
    </p>
    <p>
      The economy is heavily dependent on agriculture, particularly the export of cashew nuts. Infrastructure challenges persist, and much of the population relies on subsistence farming. Nevertheless, the country has been working with international organizations to improve education, healthcare, and governance.
    </p>
    <p>
      With its resilient people, natural beauty, and unique traditions, Guinea-Bissau offers an opportunity for sustainable development and eco-tourism in the future.
      <i>— Adapted from: Wikipedia, 2024</i>
    </p>

    <p> Visit the <a href="https://en.wikipedia.org/wiki/Guinea-Bissau" target="_blank">Wikipedia article</a></p>
    <p> Official site: <a href="http://www.guinebissau.gov.gw/" target="_blank">www.guinebissau.gov.gw</a></p>
  </div>
<!-- Footer credits -->
  <footer>
    2025 Darshan Dhobi | Lab 1 - GIS Web Mapping
  </footer>
    </form>
</body>
</html>
