import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  static final _rc = FirebaseRemoteConfig.instance;

  static Future<void> init() async {
    try {
      await _rc.setDefaults({'showEpisodeCount': true});
      await _rc.fetchAndActivate();
    } catch (e) {
      print('$e');
    }
  }

  static bool showEpisodeCount() {
    try {
      return _rc.getBool('showEpisodeCount');
    } catch (_) {
      return true;
    }
  }
}
