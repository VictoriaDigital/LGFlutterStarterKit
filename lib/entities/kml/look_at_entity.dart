/// Class that defines the `look at` entity for camera positioning in Google Earth.
/// 
/// A LookAt element specifies a viewpoint by defining a point to look at,
/// and the camera position relative to that point.
class LookAtEntity {
  /// Property that defines the look at `longitude`.
  double lng;

  /// Property that defines the look at `latitude`.
  double lat;

  /// Property that defines the look at `altitude`.
  double altitude;

  /// Property that defines the look at `range` (distance from point in meters).
  String range;

  /// Property that defines the look at `tilt` (angle from vertical, 0=straight down).
  String tilt;

  /// Property that defines the look at `heading` (compass direction, 0=north).
  String heading;

  /// Property that defines the look at `altitude mode`.
  /// Defaults to `relativeToGround`.
  String altitudeMode;

  LookAtEntity({
    required this.lng,
    required this.lat,
    required this.range,
    required this.tilt,
    required this.heading,
    this.altitude = 0,
    this.altitudeMode = 'relativeToGround',
  });

  /// Property that defines the look at `tag` with pretty formatting.
  String get tag => '''
      <LookAt>
        <longitude>$lng</longitude>
        <latitude>$lat</latitude>
        <altitude>$altitude</altitude>
        <range>$range</range>
        <tilt>$tilt</tilt>
        <heading>$heading</heading>
        <gx:altitudeMode>$altitudeMode</gx:altitudeMode>
      </LookAt>
    ''';

  /// Property that defines the look at as a single-line string for query.txt.
  String get linearTag =>
      '<LookAt><longitude>$lng</longitude><latitude>$lat</latitude><altitude>$altitude</altitude><range>$range</range><tilt>$tilt</tilt><heading>$heading</heading><gx:altitudeMode>$altitudeMode</gx:altitudeMode></LookAt>';

  /// Returns a [Map] from the current [LookAtEntity].
  Map<String, dynamic> toMap() {
    return {
      'lng': lng,
      'lat': lat,
      'altitude': altitude,
      'range': range,
      'tilt': tilt,
      'heading': heading,
      'altitudeMode': altitudeMode
    };
  }

  /// Returns a [LookAtEntity] from the given [map].
  factory LookAtEntity.fromMap(Map<String, dynamic> map) {
    return LookAtEntity(
      lng: map['lng'],
      lat: map['lat'],
      altitude: map['altitude'],
      range: map['range'],
      tilt: map['tilt'],
      heading: map['heading'],
      altitudeMode: map['altitudeMode'],
    );
  }

  /// Factory constructor for common locations
  factory LookAtEntity.earth() {
    return LookAtEntity(
      lng: 0,
      lat: 0,
      range: '20000000',
      tilt: '0',
      heading: '0',
    );
  }

  factory LookAtEntity.europe() {
    return LookAtEntity(
      lng: 10.0,
      lat: 50.0,
      range: '5000000',
      tilt: '0',
      heading: '0',
    );
  }
}
