<h1 align="center">HUNTER FRAMEWORK</h1>
<p align="center"><strong>Remote ADB Control Tool</strong></p>
<p align="center">Modified and maintained by <strong>kevinsrm</strong></p>

Hunter Framework is a command-line tool for managing Android devices through Android Debug Bridge (ADB). It provides device connection and management features, file operations, device information, logs, and screen mirroring.

## Highlights

- Wireless ADB pairing using the device's current pairing port and six-digit code.
- Wireless ADB connection using the separate connection port.
- Device management, APK installation, file transfer, screenshots, backups, and logs.
- Screen mirroring through ADB and FFplay (option 17), when the optional components are installed.

## Requirements

- Ubuntu or another Linux environment with Python 3.
- ADB (Android Platform Tools).
- Python package `tqdm`.

Install the core dependencies and command:

```bash
chmod +x setup.sh
./setup.sh
```

Then launch:

```bash
hunter
```

## Optional dependencies

Install only the components required by the features you intend to use. **FFmpeg/FFplay and Termux:X11 are not required for the other ADB features.** They are only needed for the screen-mirroring workflow described in option 17. The detailed setup guide will document that workflow separately.

## License and upstream notice

This project contains code derived from an upstream project distributed under the MIT License. The original copyright and permission notice is retained in [LICENSE](LICENSE). Modifications and maintenance for this version are by kevinsrm.
