import 'look_at_entity.dart';
import 'point_entity.dart';
import 'line_entity.dart';
import 'tour_entity.dart';

/// Class that defines a placemark in KML - the main way to mark locations.
class PlacemarkEntity {
  /// Property that defines the placemark `id`.
  String id;

  /// Property that defines the placemark `name`.
  String name;

  /// Property that defines the placemark `description`.
  String? description;

  /// Property that defines the placemark `icon` image URL.
  String? icon;

  /// Property that defines the placemark `balloon` content (HTML).
  String balloonContent;

  /// Property that defines the placemark `visibility`.
  bool visibility;

  /// Property that defines whether the placemark orbit is visible.
  bool viewOrbit;

  /// Property that defines the placemark icon `scale`.
  double scale;

  /// Property that defines the placemark `look at` entity.
  LookAtEntity? lookAt;

  /// Property that defines the placemark `point` entity.
  PointEntity point;

  /// Property that defines the placemark `line` entity (for orbits/paths).
  LineEntity? line;

  /// Property that defines the placemark `tour` entity.
  TourEntity? tour;

  PlacemarkEntity({
    this.description,
    this.icon,
    this.balloonContent = '',
    this.visibility = true,
    this.viewOrbit = false,
    this.scale = 2.5,
    this.lookAt,
    this.tour,
    this.line,
    required this.id,
    required this.name,
    required this.point,
  });

  /// Property that defines the placemark `tag` according to its current properties.
  String get tag => '''
    <Style id="high-$id">
      <IconStyle>
        <scale>${scale + 0.5}</scale>
        <Icon>
          <href>${icon ?? 'http://maps.google.com/mapfiles/kml/paddle/red-circle.png'}</href>
        </Icon>
        <hotSpot x="0.5" y="0.5" xunits="fraction" yunits="fraction" />
      </IconStyle>
    </Style>
    <Style id="normal-$id">
      <IconStyle>
        <scale>$scale</scale>
        <Icon>
          <href>${icon ?? 'http://maps.google.com/mapfiles/kml/paddle/red-circle.png'}</href>
        </Icon>
        <hotSpot x="0.5" y="0.5" xunits="fraction" yunits="fraction" />
      </IconStyle>
      ${balloonContent.isNotEmpty ? '''
      <BalloonStyle>
        <bgColor>ffffffff</bgColor>
        <text><![CDATA[$balloonContent]]></text>
      </BalloonStyle>
      ''' : ''}
    </Style>
    ${line != null ? '''
    <Style id="line-$id">
      <LineStyle>
        <color>ff4444ff</color>
        <colorMode>normal</colorMode>
        <width>3.0</width>
      </LineStyle>
      <PolyStyle>
        <color>00000000</color>
      </PolyStyle>
    </Style>
    ''' : ''}
    <StyleMap id="$id">
      <Pair>
        <key>normal</key>
        <styleUrl>normal-$id</styleUrl>
      </Pair>
      <Pair>
        <key>highlight</key>
        <styleUrl>high-$id</styleUrl>
      </Pair>
    </StyleMap>
    <Placemark id="p-$id">
      <name>$name</name>
      ${description != null ? '<description><![CDATA[$description]]></description>' : ''}
      ${lookAt != null ? lookAt!.tag : ''}
      <styleUrl>$id</styleUrl>
      ${point.tag}
      <visibility>${visibility ? 1 : 0}</visibility>
      <gx:balloonVisibility>0</gx:balloonVisibility>
    </Placemark>
    ${viewOrbit && line != null ? _orbitTag : ''}
    ${tour != null ? tour!.tag : ''}
  ''';

  String get _orbitTag => '''
    <Placemark>
      <name>Orbit - $name</name>
      <styleUrl>line-$id</styleUrl>
      ${line!.tag}
    </Placemark>
  ''';

  /// A simplified balloon-only placemark tag.
  String get balloonOnlyTag => '''
    <Style id="balloon-$id">
      <BalloonStyle>
        <bgColor>ffffffff</bgColor>
        <text><![CDATA[$balloonContent]]></text>
      </BalloonStyle>
      <LabelStyle><scale>0</scale></LabelStyle>
      <IconStyle><scale>0</scale></IconStyle>
    </Style>
    <Placemark>
      <name>$name-Balloon</name>
      <styleUrl>#balloon-$id</styleUrl>
      ${point.tag}
      <gx:balloonVisibility>${balloonContent.isEmpty ? 0 : 1}</gx:balloonVisibility>
    </Placemark>
  ''';

  /// Returns a [Map] from the current [PlacemarkEntity].
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description ?? '',
      'icon': icon ?? '',
      'visibility': visibility,
      'viewOrbit': viewOrbit,
      'scale': scale,
      'balloonContent': balloonContent,
      'lookAt': lookAt?.toMap(),
      'point': point.toMap(),
      'line': line?.toMap(),
      'tour': tour?.toMap(),
    };
  }

  /// Returns a [PlacemarkEntity] from the given [map].
  factory PlacemarkEntity.fromMap(Map<String, dynamic> map) {
    return PlacemarkEntity(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      icon: map['icon'],
      balloonContent: map['balloonContent'] ?? '',
      visibility: map['visibility'] ?? true,
      viewOrbit: map['viewOrbit'] ?? false,
      scale: (map['scale'] ?? 2.5).toDouble(),
      lookAt: map['lookAt'] != null ? LookAtEntity.fromMap(map['lookAt']) : null,
      point: PointEntity.fromMap(map['point']),
      line: map['line'] != null ? LineEntity.fromMap(map['line']) : null,
      tour: map['tour'] != null ? TourEntity.fromMap(map['tour']) : null,
    );
  }

  /// Creates a simple location marker
  factory PlacemarkEntity.simple({
    required String id,
    required String name,
    required double lat,
    required double lng,
    String? description,
    double altitude = 0,
  }) {
    return PlacemarkEntity(
      id: id,
      name: name,
      description: description,
      point: PointEntity(lat: lat, lng: lng, altitude: altitude),
    );
  }
}
