import 'package:get_it/get_it.dart';
import '../entities/kml/kml_entity.dart';
import '../entities/kml/look_at_entity.dart';
import '../entities/kml/screen_overlay_entity.dart';
import 'ssh_service.dart';
import 'file_service.dart';
import 'settings_service.dart';

/// Service responsible for all Liquid Galaxy communication and control.
///
/// Provides:
/// - Camera control (flyTo, tours)
/// - KML management (send, clear)
/// - System control (reboot, relaunch, shutdown)
/// - Screen configuration
class LGService {
  SSHService get _sshService => GetIt.I<SSHService>();
  FileService get _fileService => GetIt.I<FileService>();
  SettingsService get _settingsService => GetIt.I<SettingsService>();

  /// The master rig URL for KML file access.
  final String _url = 'http://lg1:81';

  /// Number of screens in the rig.
  int get screenAmount => _settingsService.getSettings().screenAmount;

  /// The screen number for logos (leftmost screen).
  int get logoScreen {
    if (screenAmount == 1) return 1;
    return (screenAmount / 2).floor() + 2;
  }

  /// The screen number for balloons (rightmost screen).
  int get balloonScreen {
    if (screenAmount == 1) return 1;
    return (screenAmount / 2).floor() + 1;
  }

  // ============================================================
  // CAMERA CONTROL
  // ============================================================

  /// Writes content to the query.txt file to control Google Earth.
  Future<void> query(String content) async {
    await _sshService.execute('echo "$content" > /tmp/query.txt');
  }

  /// Flies the camera to the specified [lookAt] position.
  Future<void> flyTo(LookAtEntity lookAt) async {
    await query('flytoview=${lookAt.linearTag}');
  }

  /// Starts playing a tour by [tourName].
  Future<void> startTour(String tourName) async {
    await query('playtour=$tourName');
  }

  /// Stops all running tours.
  Future<void> stopTour() async {
    await query('exittour=true');
  }

  // ============================================================
  // KML MANAGEMENT
  // ============================================================

  /// Sends a KML to the Liquid Galaxy.
  ///
  /// [kml] - The KML entity to send
  /// [images] - Optional list of images to upload (name, path pairs)
  Future<void> sendKml(
    KMLEntity kml, {
    List<Map<String, String>> images = const [],
  }) async {
    final fileName = '${kml.name}.kml';

    // Clear existing KML first
    await clearKml();

    // Upload any images
    for (var img in images) {
      final image = await _fileService.createImage(img['name']!, img['path']!);
      await _sshService.upload(image.path);
    }

    // Create and upload the KML file
    final kmlFile = await _fileService.createFile(fileName, kml.body);
    await _sshService.upload(kmlFile.path);

    // Tell Google Earth to load the KML
    await _sshService.execute('echo "$_url/$fileName" > /var/www/html/kmls.txt');
  }

  /// Sends a tour KML and optionally starts it.
  Future<void> sendTour(String tourKml, String tourName, {bool autoStart = false}) async {
    final fileName = '$tourName.kml';

    final kmlFile = await _fileService.createFile(fileName, tourKml);
    await _sshService.upload(kmlFile.path);

    // Append to kmls.txt (don't replace)
    await _sshService.execute('echo "\n$_url/$fileName" >> /var/www/html/kmls.txt');

    if (autoStart) {
      // Wait a moment for Earth to load, then start the tour
      await Future.delayed(const Duration(seconds: 2));
      await startTour(tourName);
    }
  }

  /// Sends KML content to a specific slave screen.
  Future<void> sendKMLToSlave(int screen, String content) async {
    try {
      await _sshService.execute("echo '$content' > /var/www/html/kml/slave_$screen.kml");
    } catch (e) {
      print('Error sending KML to slave $screen: $e');
    }
  }

  /// Clears KML from a specific slave screen.
  Future<void> clearSlave(int screen) async {
    final kml = KMLEntity.generateBlank('slave_$screen');
    try {
      await _sshService.execute("echo '$kml' > /var/www/html/kml/slave_$screen.kml");
    } catch (e) {
      print('Error clearing slave $screen: $e');
    }
  }

  /// Clears all KMLs from Google Earth.
  /// [keepLogos] - Whether to preserve the logos overlay
  Future<void> clearKml({bool keepLogos = true}) async {
    String query = 'echo "exittour=true" > /tmp/query.txt && > /var/www/html/kmls.txt';

    // Clear all slave screens
    for (var i = 2; i <= screenAmount; i++) {
      String blankKml = KMLEntity.generateBlank('slave_$i');
      query += " && echo '$blankKml' > /var/www/html/kml/slave_$i.kml";
    }

    // Optionally restore logos
    if (keepLogos) {
      final kml = KMLEntity(
        name: 'Logos',
        content: '<name>Logos</name>',
        screenOverlay: ScreenOverlayEntity.logos().tag,
      );
      query += " && echo '${kml.body}' > /var/www/html/kml/slave_$logoScreen.kml";
    }

    await _sshService.execute(query);
  }

  // ============================================================
  // LOGOS & OVERLAYS
  // ============================================================

  /// Sets the logos overlay on the logo screen.
  Future<void> setLogos({String name = 'Logos', String? customIcon}) async {
    final screenOverlay = customIcon != null
        ? ScreenOverlayEntity.logos(customIcon: customIcon)
        : ScreenOverlayEntity.logos();

    final kml = KMLEntity(
      name: name,
      content: '<name>Logos</name>',
      screenOverlay: screenOverlay.tag,
    );

    try {
      await sendKMLToSlave(logoScreen, kml.body);
    } catch (e) {
      print('Error setting logos: $e');
    }
  }

  /// Clears the logos overlay.
  Future<void> clearLogos() async {
    await clearSlave(logoScreen);
  }

  // ============================================================
  // SYSTEM CONTROL
  // ============================================================

  /// Reboots all Liquid Galaxy machines.
  Future<void> reboot() async {
    final pw = _settingsService.getSettings().password;

    for (var i = screenAmount; i >= 1; i--) {
      try {
        await _sshService.execute(
          'sshpass -p $pw ssh -t lg$i "echo $pw | sudo -S reboot"',
        );
      } catch (e) {
        print('Error rebooting lg$i: $e');
      }
    }
  }

  /// Relaunches Google Earth on all machines.
  Future<void> relaunch() async {
    final pw = _settingsService.getSettings().password;
    final user = _settingsService.getSettings().username;

    for (var i = screenAmount; i >= 1; i--) {
      try {
        final relaunchCommand = '''
RELAUNCH_CMD="\\
if [ -f /etc/init/lxdm.conf ]; then
  export SERVICE=lxdm
elif [ -f /etc/init/lightdm.conf ]; then
  export SERVICE=lightdm
else
  exit 1
fi
if [[ \\\$(service \\\$SERVICE status) =~ 'stop' ]]; then
  echo $pw | sudo -S service \\\${SERVICE} start
else
  echo $pw | sudo -S service \\\${SERVICE} restart
fi
" && sshpass -p $pw ssh -x -t lg@lg$i "\$RELAUNCH_CMD"
''';
        await _sshService.execute('"/home/$user/bin/lg-relaunch" > /home/$user/log.txt');
        await _sshService.execute(relaunchCommand);
      } catch (e) {
        print('Error relaunching lg$i: $e');
      }
    }
  }

  /// Shuts down all Liquid Galaxy machines.
  Future<void> shutdown() async {
    final pw = _settingsService.getSettings().password;

    for (var i = screenAmount; i >= 1; i--) {
      try {
        await _sshService.execute(
          'sshpass -p $pw ssh -t lg$i "echo $pw | sudo -S poweroff"',
        );
      } catch (e) {
        print('Error shutting down lg$i: $e');
      }
    }
  }

  // ============================================================
  // REFRESH CONFIGURATION
  // ============================================================

  /// Sets up automatic refresh on slave screens (2 second interval).
  /// Required for dynamic KML updates to appear without manual reload.
  Future<void> setRefresh() async {
    final pw = _settingsService.getSettings().password;

    const search = '<href>##LG_PHPIFACE##kml\\/slave_{{slave}}.kml<\\/href>';
    const replace =
        '<href>##LG_PHPIFACE##kml\\/slave_{{slave}}.kml<\\/href><refreshMode>onInterval<\\/refreshMode><refreshInterval>2<\\/refreshInterval>';
    final command =
        'echo $pw | sudo -S sed -i "s/$search/$replace/" ~/earth/kml/slave/myplaces.kml';
    final clear =
        'echo $pw | sudo -S sed -i "s/$replace/$search/" ~/earth/kml/slave/myplaces.kml';

    for (var i = 2; i <= screenAmount; i++) {
      final clearCmd = clear.replaceAll('{{slave}}', i.toString());
      final cmd = command.replaceAll('{{slave}}', i.toString());
      String query = 'sshpass -p $pw ssh -t lg$i \'{{cmd}}\'';

      try {
        await _sshService.execute(query.replaceAll('{{cmd}}', clearCmd));
        await _sshService.execute(query.replaceAll('{{cmd}}', cmd));
      } catch (e) {
        print('Error setting refresh on lg$i: $e');
      }
    }

    await reboot();
  }

  /// Disables automatic refresh on slave screens.
  Future<void> resetRefresh() async {
    final pw = _settingsService.getSettings().password;

    const search =
        '<href>##LG_PHPIFACE##kml\\/slave_{{slave}}.kml<\\/href><refreshMode>onInterval<\\/refreshMode><refreshInterval>2<\\/refreshInterval>';
    const replace = '<href>##LG_PHPIFACE##kml\\/slave_{{slave}}.kml<\\/href>';
    final clear =
        'echo $pw | sudo -S sed -i "s/$search/$replace/" ~/earth/kml/slave/myplaces.kml';

    for (var i = 2; i <= screenAmount; i++) {
      final cmd = clear.replaceAll('{{slave}}', i.toString());
      String query = 'sshpass -p $pw ssh -t lg$i \'$cmd\'';

      try {
        await _sshService.execute(query);
      } catch (e) {
        print('Error resetting refresh on lg$i: $e');
      }
    }

    await reboot();
  }

  // ============================================================
  // UTILITY
  // ============================================================

  /// Gets the screen count from the rig configuration.
  Future<String?> getScreenAmount() async {
    return _sshService.execute("grep -oP '(?<=DHCP_LG_FRAMES_MAX=).*' personavars.txt");
  }

  /// Tests if the connection to the Liquid Galaxy is working.
  Future<bool> testConnection() async {
    return await _sshService.testConnection();
  }
}
