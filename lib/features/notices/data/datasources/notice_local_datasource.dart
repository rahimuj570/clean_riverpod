import 'package:shared_preferences/shared_preferences.dart';

/// Saves the list of read notice IDs in SharedPreferences
/// so read state survives app restarts.
class NoticeLocalDataSource {
  NoticeLocalDataSource(this._prefs);

  static const String _readIdsKey = 'read_notice_ids';

  final SharedPreferences _prefs;

  /// Returns saved read notice IDs, or `null` on first launch.
  List<String>? getSavedReadIds() {
    return _prefs.getStringList(_readIdsKey);
  }

  Future<void> saveReadIds(List<String> ids) async {
    await _prefs.setStringList(_readIdsKey, ids);
  }

  Future<void> clear() async {
    await _prefs.remove(_readIdsKey);
  }
}
