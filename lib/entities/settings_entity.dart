/// Entity that represents the Liquid Galaxy connection settings.
class SettingsEntity {
  /// Property that defines the Liquid Galaxy master username.
  /// Defaults to 'lg'.
  String username;

  /// Property that defines the Liquid Galaxy master password.
  String password;

  /// Property that defines the Liquid Galaxy master IP address.
  String ip;

  /// Property that defines the Liquid Galaxy master SSH port.
  /// Defaults to 22.
  int port;

  /// Property that defines the number of screens in the rig.
  /// Common values: 3, 5, 7
  int screenAmount;

  SettingsEntity({
    this.username = 'lg',
    this.password = '',
    this.ip = '',
    this.port = 22,
    this.screenAmount = 3,
  });

  /// Checks if the settings are valid for connection.
  bool get isValid => ip.isNotEmpty && password.isNotEmpty;

  /// Returns a connection string for display purposes.
  String get connectionString => '$username@$ip:$port';

  /// Turns a `Map` into a `SettingsEntity`.
  factory SettingsEntity.fromMap(Map<String, dynamic> map) {
    return SettingsEntity(
      username: map['username'] ?? 'lg',
      password: map['password'] ?? '',
      ip: map['ip'] ?? '',
      port: map['port'] ?? 22,
      screenAmount: map['screenAmount'] ?? 3,
    );
  }

  /// Return a `Map` from the current `SettingsEntity`.
  Map<String, dynamic> toMap() => {
        'username': username,
        'password': password,
        'ip': ip,
        'port': port,
        'screenAmount': screenAmount,
      };

  /// Creates a copy with modified fields.
  SettingsEntity copyWith({
    String? username,
    String? password,
    String? ip,
    int? port,
    int? screenAmount,
  }) {
    return SettingsEntity(
      username: username ?? this.username,
      password: password ?? this.password,
      ip: ip ?? this.ip,
      port: port ?? this.port,
      screenAmount: screenAmount ?? this.screenAmount,
    );
  }
}
