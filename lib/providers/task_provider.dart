import 'package:flutter/foundation.dart';
import '../models/task_model.dart';

class TaskProvider with ChangeNotifier {
  final List<Task> _tasks = [
    Task(id: '1', title: 'Praktikum Pertemuan 5 - Provider State Management', course: 'Mobile Programming'),
    Task(id: '2', title: 'Rangkuman Basis Data Terdistribusi', course: 'Basis Data'),
    Task(id: '3', title: 'Desain UI/UX Aplikasi Kampus', course: 'Interaksi Manusia & Komputer'),
  ];

  List<Task> get tasks => List.unmodifiable(_tasks);

  int get totalTasks => _tasks.length;
  int get completedTasks => _tasks.where((task) => task.isDone).length;
  int get pendingTasks => totalTasks - completedTasks;

  void addTask(String title, {String course = 'Umum'}) {
    if (title.trim().isEmpty) return;
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
      course: course,
    );
    _tasks.insert(0, newTask);
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].toggle();
      notifyListeners();
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
