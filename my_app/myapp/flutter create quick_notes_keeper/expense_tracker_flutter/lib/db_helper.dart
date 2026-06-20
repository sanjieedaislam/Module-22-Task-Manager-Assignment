import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'expense_model.dart';

class DbHelper {
  static const String _key = 'expenses';

  static Future<List<Expense>> getExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_key);
    if (data == null) return [];

    final List<dynamic> jsonList = jsonDecode(data);
    return jsonList.map((e) => Expense.fromMap(e)).toList();
  }

  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();
    final List<Map<String, dynamic>> jsonList = expenses
        .map((e) => e.toMap())
        .toList();
    await prefs.setString(_key, jsonEncode(jsonList));
  }
}
