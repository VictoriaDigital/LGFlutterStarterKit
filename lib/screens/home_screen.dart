import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../services/lg_service.dart';
import '../services/ssh_service.dart';
import '../entities/kml/look_at_entity.dart';
import '../entities/kml/kml_entity.dart';
import '../entities/kml/placemark_entity.dart';
import '../widgets/connection_status.dart';
import 'settings_screen.dart';

/// The main home screen demonstrating LG Flutter Starter Kit features.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LGService _lgService = GetIt.I<LGService>();
  final SSHService _sshService = GetIt.I<SSHService>();

  bool _isConnected = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _checkConnection();
  }

  Future<void> _checkConnection() async {
    setState(() => _isLoading = true);
    final connected = await _sshService.testConnection();
    setState(() {
      _isConnected = connected;
      _isLoading = false;
    });
  }

  Future<void> _flyToLocation(String name, double lat, double lng, String range) async {
    if (!_isConnected) {
      _showNotConnectedMessage();
      return;
    }

    setState(() => _isLoading = true);
    final lookAt = LookAtEntity(
      lat: lat,
      lng: lng,
      range: range,
      tilt: '60',
      heading: '0',
    );
    await _lgService.flyTo(lookAt);
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Flying to $name...')),
      );
    }
  }

  Future<void> _sendDemoKML() async {
    if (!_isConnected) {
      _showNotConnectedMessage();
      return;
    }

    setState(() => _isLoading = true);

    // Create a simple placemark
    final placemark = PlacemarkEntity.simple(
      id: 'demo-marker',
      name: 'LG Flutter Demo',
      lat: 41.3851,
      lng: 2.1734,
      description: 'Hello from the LG Flutter Starter Kit!',
    );

    final kml = KMLEntity(
      name: 'LGFlutterDemo',
      content: placemark.tag,
    );

    await _lgService.sendKml(kml);
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Demo KML sent!')),
      );
    }
  }

  void _showNotConnectedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Not connected to Liquid Galaxy. Check settings.'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LG Flutter Starter Kit'),
        actions: [
          ConnectionStatus(isConnected: _isConnected),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
              _checkConnection();
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Status Card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Icon(
                            _isConnected ? Icons.check_circle : Icons.error,
                            color: _isConnected ? Colors.green : Colors.red,
                            size: 48,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _isConnected ? 'Connected to LG' : 'Not Connected',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: _checkConnection,
                            icon: const Icon(Icons.refresh),
                            label: const Text('Test Connection'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Demo Locations
                  Text(
                    '📍 Demo Locations',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _LocationChip(
                        label: 'Barcelona',
                        onTap: () => _flyToLocation('Barcelona', 41.3851, 2.1734, '50000'),
                      ),
                      _LocationChip(
                        label: 'New York',
                        onTap: () => _flyToLocation('New York', 40.7128, -74.0060, '50000'),
                      ),
                      _LocationChip(
                        label: 'Tokyo',
                        onTap: () => _flyToLocation('Tokyo', 35.6762, 139.6503, '50000'),
                      ),
                      _LocationChip(
                        label: 'Earth View',
                        onTap: () => _flyToLocation('Earth', 0, 0, '20000000'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // KML Demo
                  Text(
                    '📄 KML Demo',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: _sendDemoKML,
                    icon: const Icon(Icons.send),
                    label: const Text('Send Demo Placemark'),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: _isConnected ? () => _lgService.clearKml() : null,
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Clear KML'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // System Controls
                  Text(
                    '⚙️ System Controls',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isConnected
                              ? () async {
                                  await _lgService.setLogos();
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Logos set!')),
                                    );
                                  }
                                }
                              : null,
                          icon: const Icon(Icons.image),
                          label: const Text('Set Logos'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _isConnected
                              ? () async {
                                  await _lgService.relaunch();
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Relaunching...')),
                                    );
                                  }
                                }
                              : null,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Relaunch'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}

class _LocationChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LocationChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      avatar: const Icon(Icons.location_on, size: 18),
    );
  }
}
