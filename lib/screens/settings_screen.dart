import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import '../services/settings_service.dart';
import '../services/ssh_service.dart';
import '../entities/settings_entity.dart';

/// Settings screen for configuring Liquid Galaxy connection.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final SettingsService _settingsService = GetIt.I<SettingsService>();
  final SSHService _sshService = GetIt.I<SSHService>();

  final _formKey = GlobalKey<FormState>();
  final _ipController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _portController = TextEditingController();

  int _screenAmount = 3;
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    final settings = _settingsService.getSettings();
    _ipController.text = settings.ip;
    _usernameController.text = settings.username;
    _passwordController.text = settings.password;
    _portController.text = settings.port.toString();
    _screenAmount = settings.screenAmount;
  }

  Future<void> _saveSettings() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final settings = SettingsEntity(
      ip: _ipController.text.trim(),
      username: _usernameController.text.trim(),
      password: _passwordController.text,
      port: int.tryParse(_portController.text) ?? 22,
      screenAmount: _screenAmount,
    );

    await _settingsService.setSettings(settings);
    _sshService.setClient(settings);

    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Settings saved!')),
      );
    }
  }

  Future<void> _testConnection() async {
    setState(() => _isLoading = true);

    // Save current settings first
    await _saveSettings();

    // Test connection
    final success = await _sshService.testConnection();

    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? '✅ Connection successful!' : '❌ Connection failed'),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LG Settings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _isLoading ? null : _saveSettings,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Connection Section
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '🔌 Connection',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 16),

                            // IP Address
                            TextFormField(
                              controller: _ipController,
                              decoration: const InputDecoration(
                                labelText: 'LG Master IP',
                                hintText: '192.168.1.100',
                                prefixIcon: Icon(Icons.computer),
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the IP address';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Username
                            TextFormField(
                              controller: _usernameController,
                              decoration: const InputDecoration(
                                labelText: 'Username',
                                hintText: 'lg',
                                prefixIcon: Icon(Icons.person),
                                border: OutlineInputBorder(),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the username';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Password
                            TextFormField(
                              controller: _passwordController,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock),
                                border: const OutlineInputBorder(),
                                suffixIcon: IconButton(
                                  icon: Icon(_obscurePassword
                                      ? Icons.visibility
                                      : Icons.visibility_off),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                              ),
                              obscureText: _obscurePassword,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the password';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),

                            // Port
                            TextFormField(
                              controller: _portController,
                              decoration: const InputDecoration(
                                labelText: 'SSH Port',
                                hintText: '22',
                                prefixIcon: Icon(Icons.settings_ethernet),
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Screen Configuration
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '🖥️ Screen Configuration',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 16),
                            Text('Number of Screens: $_screenAmount'),
                            Slider(
                              value: _screenAmount.toDouble(),
                              min: 1,
                              max: 9,
                              divisions: 8,
                              label: _screenAmount.toString(),
                              onChanged: (value) {
                                setState(() {
                                  _screenAmount = value.toInt();
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Logo screen: ${_screenAmount == 1 ? 1 : (_screenAmount / 2).floor() + 2}\n'
                              'Balloon screen: ${_screenAmount == 1 ? 1 : (_screenAmount / 2).floor() + 1}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Action Buttons
                    ElevatedButton.icon(
                      onPressed: _testConnection,
                      icon: const Icon(Icons.wifi_tethering),
                      label: const Text('Test Connection'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: _saveSettings,
                      icon: const Icon(Icons.save),
                      label: const Text('Save Settings'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  @override
  void dispose() {
    _ipController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _portController.dispose();
    super.dispose();
  }
}
