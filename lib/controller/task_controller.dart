import 'dart:convert'; // 2. Required to use 'jsonDecode'
import 'package:flutter/material.dart';
import 'package:day42/model/task_model.dart';
import '../services/network_service.dart';

class TaskController extends ChangeNotifier {
  final NetworkService _service = NetworkService();
  
  // 3. This list will hold our mapped Dart objects
  List<TaskModel> tasks = [];
  bool isLoading = false;

  Future<void> loadTasks() async {
    isLoading = true;
    notifyListeners();

    try {
      // 4. Get the raw string
      String rawData = await _service.fetchRawTasks();

      // 5. Decode the string into a List of Maps
      List<dynamic> jsonList = jsonDecode(rawData);

      // 6. MAP the list: Convert every Map into a TaskModel object
      tasks = jsonList.map((item) => TaskModel.fromJson(item)).toList();
    } catch (e) {
      debugPrint("Error: $e");
    }

    isLoading = false;
    notifyListeners(); // 7. UI will now build the ListView using 'tasks' list
  }
}