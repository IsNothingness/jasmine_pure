import 'package:flutter/services.dart' show rootBundle;

const _versionAssets = 'lib/assets/version.txt';

String _version = "dirty";

Future<void> initVersion() async {
  try {
    _version = (await rootBundle.loadString(_versionAssets)).trim();
  } catch (_) {
    _version = "dirty";
  }
}

String currentVersion() {
  return _version;
}
