import 'package:shared_preferences/shared_preferences.dart';

class SharedprefernceHelper {
  static String userIdkey = 'USERKEY';
  static String usernamekey = 'USERNAMEKEY';
  static String useremailKey = 'USEREMAILKEY';
  static String userWalletKey = 'USERWALLEKEY';
  static String userProfileKey = 'USERPROFILEKEY';
  Future<bool> saveUserId(String getUserId) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(userIdkey, getUserId);
  }

  Future<bool> saveUserName(String getUserName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(usernamekey, getUserName);
  }

  Future<bool> saveUserEmail(String getUserEmail) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(useremailKey, getUserEmail);
  }

  Future<bool> saveUserWallet(String getUserWallet) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(userWalletKey, getUserWallet);
  }

  Future<bool> saveUserProfile(String getUserProfile) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString(userProfileKey, getUserProfile);
  }

  Future<String?> getUserId() async {
    SharedPreferences perfs = await SharedPreferences.getInstance();
    return perfs.getString(userIdkey);
  }

  Future<String?> getUserName() async {
    SharedPreferences perfs = await SharedPreferences.getInstance();
    return perfs.getString(usernamekey);
  }

  Future<String?> getUserEmail() async {
    SharedPreferences perfs = await SharedPreferences.getInstance();
    return perfs.getString(useremailKey);
  }

  Future<String?> getUserWallet() async {
    SharedPreferences perfs = await SharedPreferences.getInstance();
    return perfs.getString(userWalletKey);
  }

  Future<String?> getUserProfile() async {
    SharedPreferences perfs = await SharedPreferences.getInstance();
    return perfs.getString(userProfileKey);
  }
  Future<void> logout() async {
    SharedPreferences perfs = await SharedPreferences.getInstance();
    perfs.remove(userIdkey);
    perfs.remove(usernamekey);
    perfs.remove(useremailKey);
    perfs.remove(userWalletKey);
    perfs.remove(userProfileKey);
  }
}
