import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TaskProvider extends ChangeNotifier {
  List<dynamic> _tasks = [];
  bool _isLoading = false;

  List<dynamic> get tasks => _tasks;
  bool get isLoading => _isLoading;

  // 🚀 এপিআই থেকে টাস্কের ডাটা তুলে আনার ফাংশন
  Future<void> fetchTasks(String status) async {
    _isLoading = true;
    _tasks = []; // নতুন ডাটা আসার আগে আগের লিস্ট খালি করে নেওয়া
    notifyListeners();

    // ওস্তাদ/লাইভ ক্লাসের অফিসিয়াল টাস্ক ম্যানেজার API URL
    final url = Uri.parse(
      'https://task.teamrabbil.com/api/v1/listTaskByStatus/$status',
    );

    try {
      final response = await http.get(
        url,
        headers: {
          // 💡 আপনার লগইন বা সাইন-আপ করার পর যে 'token' পাওয়া যায়, সেটি এখানে পাস করতে হবে।
          // সাময়িকভাবে চেক করার জন্য আপনার ক্লাসের সচল টোকেনটি এখানে স্ট্রিং হিসেবে বসাতে পারেন।
          'token': 'YOUR_AUTH_TOKEN_HERE',
        },
      );

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          _tasks = responseData['data']; // এপিআই-এর ডাটা লিস্টে সেট হলো
        }
      }
    } catch (error) {
      debugPrint("API Error: $error");
    }

    _isLoading = false;
    notifyListeners(); // স্ক্রিনকে ডাটা রেন্ডার করার জন্য সিগন্যাল দেবে
  }
}
