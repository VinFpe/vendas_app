import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier{
    ThemeMode themeMode = ThemeMode.light;
    final SharedPreferencesAsync _temaSalvo = SharedPreferencesAsync();

    ThemeProvider(){
      loadTheme();
    }

    Future<void> toggleTheme() async{
        if (themeMode == ThemeMode.light){
          themeMode = ThemeMode.dark;
        } else {
          themeMode = ThemeMode.light;
        }
        notifyListeners();

        await _temaSalvo.setBool('isDark', themeMode == ThemeMode.dark);
    }

    Future<void> loadTheme() async {
    final isDark = await _temaSalvo.getBool('isDark') ?? false;

    themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}