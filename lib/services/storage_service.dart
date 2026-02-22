import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static Future<void> saveAttendance(String data) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> records = prefs.getStringList("attendance") ?? [];
    records.add(data);
    await prefs.setStringList("attendance", records);
  }
}
