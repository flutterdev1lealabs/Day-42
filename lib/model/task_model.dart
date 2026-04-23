class TaskModel {
  final int id;
  final String title;
  final bool completed;

  // Standard constructor
  TaskModel({required this.id, required this.title, required this.completed});

  // 1. Factory Constructor: This takes a Map (JSON) and turns it into a TaskModel object
  // It is called 'factory' because it creates and returns a new instance of the class
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'], // Map the 'id' field from JSON to our Dart id
      title: json['title'], // Map 'title' field
      completed: json['completed'], // Map 'completed' field
    );
  }
}