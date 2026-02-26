//  DATE        VERSION     CODER            REMARKS
//2025-06 -12     1.0     Darshan        Satrt adding new markers
//2025-06 -14     1.1     Darshan        Completed and change symbology and routes coordinates
//2025-07-19      1.2     Darshan        Integrated KML and CSV heatmap logic into crime map

// Create Google Map centered on Guinea-Bissau
function initMap() {
    const map = new google.maps.Map(document.getElementById('DHOBI'), {
        zoom: 7,
        center: { lat: 11.8598, lng: -15.5956 },
        mapTypeId: 'satellite'
    });
    // New Markers
    const markers = [

        { label: 'Mine', lat: 11.088975460678908, lng: -13.788781998754162, description: 'Bauxite Mine - Boé Region', icon: 'http://maps.google.com/mapfiles/ms/icons/yellow-dot.png' },
        { label: 'Plantation', lat: 11.897085614002364, lng: -15.75879924166152, description: 'Cashew Plantation - Oio Region', icon: 'http://maps.google.com/mapfiles/ms/icons/yellow-dot.png' },
        { label: 'Industrial Site', lat: 11.87232485689296, lng: -15.573891928371182, description: 'Bissau Cement Factory', icon: 'http://maps.google.com/mapfiles/ms/icons/yellow-dot.png' },
        { label: 'Highest Peak', lat: 11.684455750601217, lng: -13.888368640127078, description: 'Monte Tchinchã (Highest Peak)', icon: 'http://maps.google.com/mapfiles/ms/icons/yellow-dot.png' }
    ];


    pins.forEach(function (pin)
    {
        var marker = new google.maps.Marker({
            position: { lat: pin.Lat, lng: pin.Lng },
            map: map,
            title: pin.Message
        });

        // Optional info window on click
        var infowindow = new google.maps.InfoWindow({
            content: pin.Message
        });

        marker.addListener("click", function () {
            infowindow.open(map, marker);
        });
    });

    markers.forEach(markerData => {
        const marker = new google.maps.Marker({
            position: { lat: markerData.lat, lng: markerData.lng },
            map: map,
            title: markerData.label,
            icon: markerData.icon || undefined
        });

        const infoWindow = new google.maps.InfoWindow({
            content: `<strong>${markerData.label}</strong><br>${markerData.description}`
        });

        marker.addListener("click", () => {
            infoWindow.open(map, marker);
        });
    });

    //Define route path (Airport to Capital Building)

    const routeCoordinates = [

        { lat: 11.889307474368362, lng: -15.65124667716932 },
        { lat: 11.88958604836666, lng: -15.65059713841015 },
        { lat: 11.889286846867337, lng: -15.649763027229818 },
        { lat: 11.887601951610693, lng: -15.65019030791711 },
        { lat: 11.887241099943223, lng: -15.650005959619568 },
        { lat: 11.88738059581389, lng: -15.649149021571366 },
        { lat: 11.886770702225508, lng: -15.648613732654017 },
        { lat: 11.884373473707972, lng: -15.644842259640646 },
        { lat: 11.87822703076067, lng: -15.637238430182482 },
        { lat: 11.871600756853905, lng: -15.6316994924072 },
        { lat: 11.864533251500388, lng: -15.62712170035202 },
        { lat: 11.860589966813231, lng: -15.620978989548043 },
        { lat: 11.858087309516092, lng: -15.613104577059024 },
        { lat: 11.858249053805034, lng: -15.604920772228663 },
        { lat: 11.858462433294331, lng: -15.600034459975792 },
        { lat: 11.858654938656883, lng: -15.596802614018758 },
        { lat: 11.858711680319912, lng: -15.593646704961733 },
        { lat: 11.858797160418503, lng: -15.591857616141542 },
        { lat: 11.859385346810543, lng: -15.58965863164799 },
        { lat: 11.859873163420811, lng: -15.588819600550499 },
        { lat: 11.861228648081994, lng: -15.586982860152723 },
        { lat: 11.862296864370219, lng: -15.585525845961813 },
        { lat: 11.862791974001963, lng: -15.584908119576188 },
        { lat: 11.863051083934817, lng: -15.584781626267967 },
        { lat: 11.863513670737698, lng: -15.585170843381816 },
        { lat: 11.86390643407788, lng: -15.584913049247126 }
    ];
    // Draw route as polyline on the map
    const roadRoute = new google.maps.Polyline({
        path: routeCoordinates,
        geodesic: true,
        strokeColor: "#7FFF00",
        strokeOpacity: 1.0,
        strokeWeight: 5
    });

    roadRoute.setMap(map);
}

function initTorontoMap() {

    //  Create Google Map for Toronto area 

    const map = new google.maps.Map(document.getElementById('ProjectMap'), {
        zoom: 7,
        center: { lat: 43.654544734262, lng: -79.38481403217855 },
        mapTypeId: 'satellite'
    });
    //  Array of simulated crime events in Toronto
    const torontoCrimes = [
        { label: "Robbery", lat: 43.6515, lng: -79.3832, description: "Queen St W" },
        { label: "Assault", lat: 43.6560, lng: -79.3805, description: "Yonge & Dundas" },
        { label: "Burglary", lat: 43.6528, lng: -79.3972, description: "Spadina Ave" },
        { label: "Theft", lat: 43.6699, lng: -79.3917, description: "Bloor St" },
        { label: "Weapon Possession", lat: 43.6892, lng: -79.4957, description: "Jane St" },
        { label: "Drug Offense", lat: 43.6390, lng: -79.4266, description: "Parkdale" },
        { label: "Harassment", lat: 43.7574, lng: -79.2185, description: "Scarborough" },
        { label: "Fraud", lat: 43.6486, lng: -79.3810, description: "Bay St" },
        { label: "Arson", lat: 43.6542, lng: -79.4443, description: "Dundas West" },
        { label: "Vandalism", lat: 43.6720, lng: -79.2964, description: "The Beaches" }
    ];

    torontoCrimes.forEach(crime => {
        const marker = new google.maps.Marker({
            position: { lat: crime.lat, lng: crime.lng },
            map: map,
            title: crime.label
        });

        const infoWindow = new google.maps.InfoWindow({
            content: `<strong>${crime.label}</strong><br>${crime.description}`
        });

        marker.addListener("click", () => {
            infoWindow.open(map, marker);
        });
    });
}


// CSV Heatmap Viewer

function loadKmlPolygon(map) {
    const kmlUrl = "https://raw.githubusercontent.com/Darshan291198/Lab3/refs/heads/main/world_country_boundaries_kml.kml";
    console.log("Loading KML from:", kmlUrl);

    kmlLayer = new google.maps.KmlLayer({
        url: kmlUrl,
        preserveViewport: true,
        map: map
    });

    kmlLayer.addListener("status_changed", function () {
        const status = kmlLayer.getStatus();
        if (status !== google.maps.KmlLayerStatus.OK) {
            console.error("KML failed to load. Status:", status);
        } else {
            console.log("KML loaded successfully");
        }
    });
}

// Initializes crime heatmap from CSV data via AJAX
function initCrimeMap() {
    console.log("initCrimeMap running.");

    const map = new google.maps.Map(document.getElementById("map"), {
        zoom: 11,
        center: { lat: 38.55, lng: -121.4 },
        mapTypeId: "hybrid"
    });

    //  Fetch data from ASP.NET WebMethod
    $.ajax({
        type: "POST",
        url: "CSVMap.aspx/PutTheCSVOnTheMap",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            console.log("Response received from server.");
            const data = response.d;

            if (!Array.isArray(data) || data.length === 0) {
                console.warn("No data received for heatmap.");
                return;
            }

            console.log("Heatmap data sample:", data[0]);

            // Convert to heatmap format
            const heatData = data.map(item => ({
                location: new google.maps.LatLng(item.Lat, item.Long),
                weight: item.Weight
            }));

            // Create and display heatmap layer
            const heatmap = new google.maps.visualization.HeatmapLayer({
                data: heatData,
                radius: 20
            });

            heatmap.setMap(map);
        },
        error: function (xhr, status, error) {
            console.error("Heatmap AJAX error:", error);
        }
        

    });



    loadKmlPolygon(map);
   
}
