/// Class that defines a screen overlay in KML for logos, HUD elements.
class ScreenOverlayEntity {
  /// Property that defines the screen overlay `name`.
  String name;

  /// Property that defines the screen overlay `icon url`.
  String icon;

  /// Overlay position X (0=left, 1=right, as fraction).
  double overlayX;

  /// Overlay position Y (0=bottom, 1=top, as fraction).
  double overlayY;

  /// Screen position X (where on screen, as fraction).
  double screenX;

  /// Screen position Y (where on screen, as fraction).
  double screenY;

  /// Size X in pixels.
  double sizeX;

  /// Size Y in pixels.
  double sizeY;

  ScreenOverlayEntity({
    required this.name,
    this.icon = '',
    required this.overlayX,
    required this.overlayY,
    required this.screenX,
    required this.screenY,
    required this.sizeX,
    required this.sizeY,
  });

  /// Property that defines the screen overlay `tag`.
  String get tag => '''
      <ScreenOverlay>
        <name>$name</name>
        <Icon>
          <href>$icon</href>
        </Icon>
        <color>ffffffff</color>
        <overlayXY x="$overlayX" y="$overlayY" xunits="fraction" yunits="fraction"/>
        <screenXY x="$screenX" y="$screenY" xunits="fraction" yunits="fraction"/>
        <rotationXY x="0" y="0" xunits="fraction" yunits="fraction"/>
        <size x="$sizeX" y="$sizeY" xunits="pixels" yunits="pixels"/>
      </ScreenOverlay>
    ''';

  /// Generates a standard logo overlay for bottom-left position.
  factory ScreenOverlayEntity.logos({String? customIcon}) {
    return ScreenOverlayEntity(
      name: 'LogoSO',
      icon: customIcon ?? 'https://i.imgur.com/p3uiWAy.png',
      overlayX: 0,
      overlayY: 1,
      screenX: 0.02,
      screenY: 0.95,
      sizeX: 500,
      sizeY: 500,
    );
  }

  /// Generates a top-right corner overlay (e.g., for status indicators).
  factory ScreenOverlayEntity.topRight({
    required String name,
    required String icon,
    double sizeX = 200,
    double sizeY = 200,
  }) {
    return ScreenOverlayEntity(
      name: name,
      icon: icon,
      overlayX: 1,
      overlayY: 1,
      screenX: 0.98,
      screenY: 0.95,
      sizeX: sizeX,
      sizeY: sizeY,
    );
  }

  /// Generates a center overlay (e.g., for loading screens).
  factory ScreenOverlayEntity.center({
    required String name,
    required String icon,
    double sizeX = 400,
    double sizeY = 400,
  }) {
    return ScreenOverlayEntity(
      name: name,
      icon: icon,
      overlayX: 0.5,
      overlayY: 0.5,
      screenX: 0.5,
      screenY: 0.5,
      sizeX: sizeX,
      sizeY: sizeY,
    );
  }
}
