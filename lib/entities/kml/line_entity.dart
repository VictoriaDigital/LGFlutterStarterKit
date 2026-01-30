/// Class that defines a line/path in KML for orbits, routes, boundaries.
class LineEntity {
  /// Property that defines the line `id`.
  String id;

  /// Property that defines the line `coordinates` list.
  /// Each coordinate is a Map with 'lng', 'lat', 'altitude'.
  List<Map<String, double>> coordinates;

  /// Property that defines the line `draw order`.
  double drawOrder;

  /// Property that defines the line `altitude mode`.
  String altitudeMode;

  LineEntity({
    required this.id,
    required this.coordinates,
    this.drawOrder = 0,
    this.altitudeMode = 'relativeToGround',
  });

  /// Property that defines the line tag as a Polygon (closed path).
  String get tag => '''
      <Polygon id="$id">
        <extrude>0</extrude>
        <altitudeMode>$altitudeMode</altitudeMode>
        <outerBoundaryIs>
          <LinearRing>
            <coordinates>
              $linearCoordinates
            </coordinates>
          </LinearRing>
        </outerBoundaryIs>
      </Polygon>
    ''';

  /// Property that defines the line as a LineString (open path).
  String get lineStringTag => '''
      <LineString id="$id">
        <extrude>0</extrude>
        <altitudeMode>$altitudeMode</altitudeMode>
        <coordinates>$linearCoordinates</coordinates>
      </LineString>
    ''';

  /// Property that defines the line coordinates as a space-separated string.
  String get linearCoordinates {
    return coordinates
        .map((coord) => '${coord['lng']},${coord['lat']},${coord['altitude']}')
        .join(' ');
  }

  /// Returns a [Map] from the current [LineEntity].
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'coordinates': coordinates,
      'altitudeMode': altitudeMode,
      'drawOrder': drawOrder,
    };
  }

  /// Returns a [LineEntity] from the given [map].
  factory LineEntity.fromMap(Map<String, dynamic> map) {
    return LineEntity(
      id: map['id'],
      coordinates: List<Map<String, double>>.from(map['coordinates']),
      altitudeMode: map['altitudeMode'] ?? 'relativeToGround',
      drawOrder: (map['drawOrder'] ?? 0).toDouble(),
    );
  }

  /// Creates a circular orbit path around a point
  factory LineEntity.orbit({
    required String id,
    required double centerLat,
    required double centerLng,
    required double radiusDegrees,
    double altitude = 0,
    int segments = 36,
  }) {
    List<Map<String, double>> coords = [];
    for (int i = 0; i <= segments; i++) {
      double angle = (i / segments) * 2 * 3.14159;
      coords.add({
        'lng': centerLng + radiusDegrees * 1.5 * (i / segments < 0.5 ? 1 : -1) * (0.5 - (i / segments - 0.5).abs()) * 4,
        'lat': centerLat + radiusDegrees * (i / segments < 0.5 ? 1 : -1) * (0.25 - (i / segments - 0.25).abs()) * 4,
        'altitude': altitude,
      });
    }
    return LineEntity(id: id, coordinates: coords);
  }
}
