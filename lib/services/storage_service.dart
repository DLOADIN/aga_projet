import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';
import 'firebase_service.dart';

class StorageService {
  static const String _tasksKey = 'tasks_json_list_v1';
  static const String _useFirebaseKey = 'use_firebase';

  // Check if user wants to use Firebase
  Future<bool> shouldUseFirebase() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_useFirebaseKey) ?? false;
  }

  // Set Firebase preference
  Future<void> setFirebasePreference(bool useFirebase) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_useFirebaseKey, useFirebase);
  }

  // Migrate local tasks to Firebase
  Future<void> migrateToFirebase() async {
    final localTasks = await _loadLocalTasks();
    if (localTasks.isNotEmpty && FirebaseService.currentUserId != null) {
      for (final task in localTasks) {
        await FirebaseService.addTask(task);
      }
      // Clear local storage after migration
      await _clearLocalTasks();
    }
  }

  // Get tasks stream (Firebase or local)
  Stream<List<Task>> getTasksStream() {
    return Stream.fromFuture(shouldUseFirebase()).asyncExpand((useFirebase) {
      if (useFirebase && FirebaseService.currentUserId != null) {
        return FirebaseService.getTasks();
      } else {
        return Stream.fromFuture(loadTasks());
      }
    });
  }

  // Load tasks (Firebase or local)
  Future<List<Task>> loadTasks() async {
    if (await shouldUseFirebase() && FirebaseService.currentUserId != null) {
      return FirebaseService.getTasks().first;
    } else {
      return _loadLocalTasks();
    }
  }

  // Local storage methods
  Future<List<Task>> _loadLocalTasks() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_tasksKey);
    if (raw == null || raw.isEmpty) {
      return <Task>[];
    }
    try {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((dynamic e) => Task.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return <Task>[];
    }
  }

  Future<void> _saveLocalTasks(List<Task> tasks) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      tasks.map((Task t) => t.toJson()).toList(),
    );
    await prefs.setString(_tasksKey, encoded);
  }

  Future<void> _clearLocalTasks() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tasksKey);
  }

  // Legacy methods for backwards compatibility
  Future<void> saveTasks(List<Task> tasks) async {
    if (await shouldUseFirebase() && FirebaseService.currentUserId != null) {
      // For Firebase, we don't need this method as tasks are saved individually
      // This is kept for backwards compatibility
      return;
    } else {
      await _saveLocalTasks(tasks);
    }
  }

  Future<void> addTask(Task task) async {
    if (await shouldUseFirebase() && FirebaseService.currentUserId != null) {
      await FirebaseService.addTask(task);
    } else {
      final List<Task> tasks = await _loadLocalTasks();
      tasks.add(task);
      await _saveLocalTasks(tasks);
    }
  }

  Future<void> updateTask(Task updated) async {
    if (await shouldUseFirebase() && FirebaseService.currentUserId != null) {
      await FirebaseService.updateTask(updated);
    } else {
      final List<Task> tasks = await _loadLocalTasks();
      final int index = tasks.indexWhere((Task t) => t.id == updated.id);
      if (index != -1) {
        tasks[index] = updated;
        await _saveLocalTasks(tasks);
      }
    }
  }

  Future<void> deleteTask(String id) async {
    if (await shouldUseFirebase() && FirebaseService.currentUserId != null) {
      await FirebaseService.deleteTask(id);
    } else {
      final List<Task> tasks = await _loadLocalTasks();
      tasks.removeWhere((Task t) => t.id == id);
      await _saveLocalTasks(tasks);
    }
  }

  Future<void> toggleTaskCompletion(String taskId, bool isCompleted) async {
    if (await shouldUseFirebase() && FirebaseService.currentUserId != null) {
      await FirebaseService.toggleTaskCompletion(taskId, isCompleted);
    } else {
      final List<Task> tasks = await _loadLocalTasks();
      final int index = tasks.indexWhere((Task t) => t.id == taskId);
      if (index != -1) {
        tasks[index] = tasks[index].copyWith(isCompleted: isCompleted);
        await _saveLocalTasks(tasks);
      }
    }
  }
}
