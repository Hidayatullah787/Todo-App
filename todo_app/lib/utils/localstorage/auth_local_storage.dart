import 'package:todo_app/app_module/signup/models/signup_model_class.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalStorage {
  static const String _keyUsername = "username";
  static const String _keyEmail = "email";
  static const String _keyPassword = "auth_password";
  static const String _keyIsLogged = "auth_islogged";

  static Future<void> setData(SignupModelClass user) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString(_keyUsername, user.username!);
    await pref.setString(_keyEmail, user.email!);
    await pref.setString(_keyPassword, user.password!);
    await pref.setBool(_keyIsLogged, false);
  }

  static Future<SignupModelClass?> getData() async {
    final pref = await SharedPreferences.getInstance();
    String? username = pref.getString(_keyUsername);
    String? email = pref.getString(_keyEmail);
    String? password = pref.getString(_keyPassword);
    if (username == null || email == null || password == null) return null;
    return SignupModelClass(
      username: username,
      email: email,
      password: password,
    );
  }

  static Future<void> setIsLogged(bool value) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_keyIsLogged, value);
  }

  static Future<bool> getIsLogged() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool(_keyIsLogged) ?? false;
  }

  static Future<bool> checkLogin(String email, String password) async {
    final pref = await SharedPreferences.getInstance();
    final String? savedEmail = pref.getString(_keyEmail);
    final String? savedPassword = pref.getString(_keyPassword);
    return email == savedEmail && password == savedPassword;
  }

  static Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_keyIsLogged, false);
  }
}
