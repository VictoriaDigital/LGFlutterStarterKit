# Testing Without a Physical LG Rig

## Overview

You can develop and test LG Flutter apps without access to a physical Liquid Galaxy rig. This workflow explains how.

## Option 1: Connection Mock Mode

For UI development, you can work without any LG connection:

1. The app handles disconnected state gracefully
2. All LG commands will fail silently (or show error messages)
3. Focus on UI/UX development

## Option 2: Virtual LG Rig

If you need to test actual KML output, set up a virtual rig:

### Requirements
- Docker installed
- Basic networking knowledge

### Steps

1. **Run LG Docker Container** (if available):
   ```bash
   # Check LG community for Docker images
   docker pull liquidgalaxy/lg-docker
   docker run -p 22:22 -p 81:81 liquidgalaxy/lg-docker
   ```

2. **Configure App**:
   - IP: `localhost` or `127.0.0.1`
   - Port: `22`
   - Username: (as per container)
   - Password: (as per container)

3. **Verify**:
   - Test connection in settings
   - Send a simple flyTo command
   - Check container logs for query.txt writes

## Option 3: Command Logging

For debugging without any LG:

1. Modify `ssh_service.dart` to log commands instead of executing:

```dart
Future<String?> execute(String command) async {
  // Debug mode: log instead of execute
  print('LG Command: $command');
  return 'mock_success';
}
```

2. Watch the console for LG commands
3. Verify the commands look correct

## Option 4: KML Validation

Test your KML output without LG:

1. Generate KML using your entities
2. Save to a file
3. Open in Google Earth desktop
4. Verify placemarks, tours, overlays appear correctly

```dart
// In debug code
final kml = KMLEntity(name: 'Test', content: placemark.tag);
print(kml.body);  // Copy this to a .kml file
```

## Best Practices

1. **Always handle disconnected state** - Your app should work (with limited features) offline
2. **Log commands during development** - Helps debug without constant LG access
3. **Validate KML separately** - Google Earth desktop is your friend
4. **Document tested scenarios** - Note what works so you can demo with confidence
