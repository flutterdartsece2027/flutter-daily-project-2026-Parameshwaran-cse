import 'package:shared_preferences/shared_preferences.dart';

class StorageService {

  static Future<SharedPreferences>
  prefs() async {

    return await SharedPreferences
        .getInstance();

  }

}