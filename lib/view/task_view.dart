import 'package:flutter/material.dart';
import 'package:day42/controller/task_controller.dart';

class TaskListView extends StatelessWidget {
  final TaskController _controller = TaskController();

  TaskListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mapped Task List")),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, child) {
          if (_controller.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (_controller.tasks.isEmpty) {
            return Center(
              child: ElevatedButton(
                onPressed: () => _controller.loadTasks(),
                child: const Text("Fetch and Map Tasks"),
              ),
            );
          }

          // 8. Display the mapped list in a professional ListView
          return ListView.builder(
            itemCount: _controller.tasks.length,
            itemBuilder: (context, index) {
              final task = _controller.tasks[index]; // Get the TaskModel object
              return ListTile(
                leading: CircleAvatar(child: Text(task.id.toString())),
                title: Text(task.title),
                trailing: Icon(
                  task.completed ? Icons.check_circle : Icons.pending,
                  color: task.completed ? Colors.green : Colors.orange,
                ),
              );
            },
          );
        },
      ),
    );
  }
}