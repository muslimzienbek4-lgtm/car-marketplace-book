import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';

class AppSettings {
  static const _themeKey = 'theme_mode';
  static const _colorKey = 'color_selected';
  static const _tabKey = 'selected_tab';
  static const _brandKey = 'selected_brand';
  static const _priceKey = 'max_price';
  static const _sortKey = 'sort_by';
  static const _favoritesKey = 'favorite_ids';

  static Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  }

  static Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_themeKey);

    if (value == ThemeMode.dark.name) return ThemeMode.dark;
    return ThemeMode.light;
  }

  static Future<void> saveColorSelection(ColorSelection color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_colorKey, color.index);
  }

  static Future<ColorSelection> loadColorSelection() async {
    final prefs = await SharedPreferences.getInstance();
    final index = prefs.getInt(_colorKey) ?? ColorSelection.blueGrey.index;
    return ColorSelection.values[index];
  }

  static Future<void> saveSelectedTab(int tab) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_tabKey, tab);
  }

  static Future<int> loadSelectedTab() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_tabKey) ?? 0;
  }

  static Future<void> saveSelectedBrand(String brand) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_brandKey, brand);
  }

  static Future<String> loadSelectedBrand() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_brandKey) ?? 'All';
  }

  static Future<void> saveMaxPrice(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_priceKey, value);
  }

  static Future<double> loadMaxPrice() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_priceKey) ?? 30000000;
  }

  static Future<void> saveSortBy(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sortKey, value);
  }

  static Future<String> loadSortBy() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_sortKey) ?? 'Default';
  }

  static Future<void> saveFavoriteIds(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _favoritesKey,
      ids.map((id) => id.toString()).toList(),
    );
  }

  static Future<List<int>> loadFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final values = prefs.getStringList(_favoritesKey) ?? [];
    return values.map(int.parse).toList();
  }
}