import 'package:get_it/get_it.dart';
import 'package:ssh2/ssh2.dart';
import '../entities/settings_entity.dart';
import 'settings_service.dart';

/// Service that manages SSH connections to the Liquid Galaxy master.
///
/// This service provides:
/// - SSH connection management
/// - Command execution on LG machines
/// - SFTP file uploads
class SSHService {
  SettingsService get _settingsService => GetIt.I<SettingsService>();

  /// The SSH client instance.
  SSHClient? _client;

  /// Returns the current SSH client.
  SSHClient? get client => _client;

  /// Whether the client is initialized.
  bool get isInitialized => _client != null;

  /// Initializes the SSH client with current settings.
  void init() {
    final settings = _settingsService.getSettings();
    if (settings.isValid) {
      setClient(settings);
    }
  }

  /// Sets up the SSH client with the given [settings].
  void setClient(SettingsEntity settings) {
    _client = SSHClient(
      host: settings.ip,
      port: settings.port,
      username: settings.username,
      passwordOrKey: settings.password,
    );
  }

  /// Connects to the LG master, executes a [command], and disconnects.
  ///
  /// Returns the command output, or null if connection failed.
  Future<String?> execute(String command) async {
    if (_client == null) return null;

    try {
      String result = await connect();

      String? execResult;
      if (result == 'session_connected') {
        execResult = await _client!.execute(command);
      }

      await disconnect();
      return execResult;
    } catch (e) {
      print('SSH execute error: $e');
      return null;
    }
  }

  /// Connects to the LG master.
  Future<String> connect() async {
    if (_client == null) return 'no_client';
    final result = await _client!.connect();
    return result ?? 'connection_failed';
  }

  /// Disconnects from the LG master.
  Future<void> disconnect() async {
    if (_client != null) {
      await _client!.disconnect();
    }
  }

  /// Tests the SSH connection.
  /// Returns true if connection successful.
  Future<bool> testConnection() async {
    if (_client == null) return false;

    try {
      String result = await connect();
      await disconnect();
      return result == 'session_connected';
    } catch (e) {
      print('Connection test failed: $e');
      return false;
    }
  }

  /// Uploads a file to the LG master via SFTP.
  ///
  /// [filePath] - Local path to the file
  /// [toPath] - Destination path on LG (defaults to /var/www/html)
  /// [onProgress] - Optional progress callback
  Future<bool> upload(
    String filePath, {
    String toPath = '/var/www/html',
    Function(int)? onProgress,
  }) async {
    if (_client == null) return false;

    try {
      await connect();
      final result = await _client!.connectSFTP();

      if (result == 'sftp_connected') {
        await _client!.sftpUpload(
          path: filePath,
          toPath: toPath,
          callback: (progress) {
            print('Upload progress: $progress');
            onProgress?.call(progress);
          },
        );
        await disconnect();
        return true;
      }
      await disconnect();
      return false;
    } catch (e) {
      print('Upload error: $e');
      await disconnect();
      return false;
    }
  }

  /// Executes a command on a specific slave machine.
  ///
  /// [slaveNumber] - The slave number (2, 3, 4, etc.)
  /// [command] - The command to execute
  Future<String?> executeOnSlave(int slaveNumber, String command) async {
    final settings = _settingsService.getSettings();
    final pw = settings.password;
    final query = 'sshpass -p $pw ssh -t lg$slaveNumber \'$command\'';
    return execute(query);
  }

  /// Executes a command on all slave machines.
  Future<void> executeOnAllSlaves(String command) async {
    final settings = _settingsService.getSettings();
    for (var i = 2; i <= settings.screenAmount; i++) {
      await executeOnSlave(i, command);
    }
  }
}
