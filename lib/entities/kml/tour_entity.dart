/// Class that defines animated tours in KML for fly-through sequences.
class TourEntity {
  /// Property that defines the tour [name].
  String name;

  /// Property that defines the animated [placemark] id.
  String? placemarkId;

  /// Property that defines the tour [initial coordinate].
  Map<String, double>? initialCoordinate;

  /// Property that defines the tour waypoints [coordinates].
  /// Each waypoint is a Map with 'lng', 'lat', 'altitude', and optional 'heading', 'tilt', 'range'.
  List<Map<String, dynamic>> coordinates;

  /// Duration for each waypoint transition in seconds.
  double waypointDuration;

  TourEntity({
    required this.name,
    this.placemarkId,
    this.initialCoordinate,
    required this.coordinates,
    this.waypointDuration = 2.0,
  });

  /// Returns a complete KML document containing just this tour.
  String get tourKml => '''
<?xml version="1.0" encoding="UTF-8"?>
<kml xmlns="http://www.opengis.net/kml/2.2" xmlns:gx="http://www.google.com/kml/ext/2.2" xmlns:kml="http://www.opengis.net/kml/2.2" xmlns:atom="http://www.w3.org/2005/Atom">
  <Document>
    <name>Tour</name>
    <open>1</open>
    <Folder>
      $tag
    </Folder>
  </Document>
</kml>
  ''';

  /// Gets the tour tag for embedding in other KML documents.
  String get tag => '''
    <gx:Tour>
      <name>$name</name>
      <gx:Playlist>
        $_flyTos
      </gx:Playlist>
    </gx:Tour>
  ''';

  /// Generates all FlyTo elements from the coordinates.
  String get _flyTos {
    String flyTos = '';

    for (var coord in coordinates) {
      final lng = coord['lng'];
      final lat = coord['lat'];
      final alt = coord['altitude'] ?? 0;
      final heading = coord['heading'] ?? 0;
      final tilt = coord['tilt'] ?? 45;
      final range = coord['range'] ?? 1000000;
      final duration = coord['duration'] ?? waypointDuration;

      flyTos += '''
        <gx:FlyTo>
          <gx:duration>$duration</gx:duration>
          <gx:flyToMode>smooth</gx:flyToMode>
          <LookAt>
            <longitude>$lng</longitude>
            <latitude>$lat</latitude>
            <altitude>$alt</altitude>
            <heading>$heading</heading>
            <tilt>$tilt</tilt>
            <range>$range</range>
            <gx:altitudeMode>relativeToGround</gx:altitudeMode>
          </LookAt>
        </gx:FlyTo>
      ''';

      // If there's a placemark to animate, update its position
      if (placemarkId != null) {
        flyTos += '''
        <gx:AnimatedUpdate>
          <gx:duration>0.5</gx:duration>
          <Update>
            <targetHref/>
            <Change>
              <Placemark targetId="$placemarkId">
                <Point>
                  <coordinates>$lng,$lat,$alt</coordinates>
                </Point>
              </Placemark>
            </Change>
          </Update>
        </gx:AnimatedUpdate>
        ''';
      }
    }

    // Add final wait
    flyTos += '''
        <gx:Wait>
          <gx:duration>2</gx:duration>
        </gx:Wait>
    ''';

    return flyTos;
  }

  /// Returns a [Map] from the current [TourEntity].
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'placemarkId': placemarkId,
      'initialCoordinate': initialCoordinate,
      'coordinates': coordinates,
      'waypointDuration': waypointDuration,
    };
  }

  /// Returns a [TourEntity] from the given [map].
  factory TourEntity.fromMap(Map<String, dynamic> map) {
    return TourEntity(
      name: map['name'],
      placemarkId: map['placemarkId'],
      initialCoordinate: map['initialCoordinate'] != null
          ? Map<String, double>.from(map['initialCoordinate'])
          : null,
      coordinates: List<Map<String, dynamic>>.from(map['coordinates']),
      waypointDuration: (map['waypointDuration'] ?? 2.0).toDouble(),
    );
  }

  /// Creates a simple tour visiting a list of locations
  factory TourEntity.fromLocations({
    required String name,
    required List<Map<String, double>> locations,
    double duration = 3.0,
    double range = 500000,
    double tilt = 60,
  }) {
    return TourEntity(
      name: name,
      coordinates: locations.map((loc) => {
        'lng': loc['lng']!,
        'lat': loc['lat']!,
        'altitude': loc['altitude'] ?? 0.0,
        'range': range,
        'tilt': tilt,
        'duration': duration,
      }).toList(),
    );
  }
}
