<!--      DATE        VERSION     CODER            REMARKS-->
 <!--  2025-06-12       1.0       Darshan        Satrt Converting from js to aspx -->
 <!--  2025-06-13       1.1       Darshan         Completed with ProfileMap conversion -->

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dhobi.aspx.cs" Inherits="DHOBI_LAB_02.Dhobi" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
      <meta charset="UTF-8">
  <title>Darshan Dhobi - About Me</title>
 
    <!-- Link to external CSS file for consistent styling -->

  <link rel="stylesheet" href="Dhobi.css">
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
  <h1>Hello, I’m Darshan Dhobi</h1>

  <div>
  <img src="Image\Darshan.JPG" alt="Darshan's Photo" width="250">
  </div>

        <!-- Personal Introduction Paragraph -->

  <div>
    <p><b>About Me:</b></p>
    <p>
      Hello, my name is Darshan Dhobi. I'm a huge enthusiast of GIS and drone technology. I enjoy working with maps and aerial photos to see things more closely in order to better understand different places, spot patterns, and help solve real problems. I prefer to utilize software like ArcGIS and Google Earth to design informative maps that support planning, increase accessibility, and help protect the environment. I also enjoy how drones give us a new view of the world and with useful information from overhead.

I'm constantly keen to learn and discover new things, especially regarding applying technology for a positive influence. I would like to work on projects based on urban design, disaster relief, and keeping the environment intact. During my leisure time, I like to travel, photography is one of my passions, and I like to interact with people who understand my geospatial interests. Maps to me aren't just pictures — they tell important stories and allow people to make better decisions.
    </p>
  </div>

  <h3>My Interests</h3>
  <ol>
    <li>GIS & Remote Sensing</li>
    <li>Drones and UAVs</li>
    <li>Urban Planning</li>
  </ol>

  <p>Visit my favorite site: <a href="https://www.esri.com" target="_blank">ESRI Website</a></p>

  <hr>
         <!-- Footer Section -->
  <footer>
    <p><i>Created by Darshan Dhobi | May 2025</i></p>
  </footer>
    </form>
</body>
</html>
