import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TaskProvider extends ChangeNotifier {
  List<dynamic> _tasks = [];
  bool _isLoading = false;

  List<dynamic> get tasks => _tasks;
  bool get isLoading => _isLoading;

  Future<void> fetchTasks(String status) async {
    _isLoading = true;
    _tasks = [];
    notifyListeners();

    final url = Uri.parse(
      'https://task.teamrabbil.com/api/v1/listTaskByStatus/$status',
    );

    try {
      final response = await http.get(
        url,
        headers: {'token': 'YOUR_AUTH_TOKEN_HERE'},
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          _tasks = responseData['data'];
        }
      }
    } catch (error) {
      debugPrint("API Error: $error");
    }

    _isLoading = false;
    notifyListeners();
  }
}
