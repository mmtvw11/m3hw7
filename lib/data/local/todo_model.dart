import 'package:drift/drift.dart';
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'todo_model.dart';

class TodoCubit extends Cubit<List<Todo>> {
  TodoCubit() : super([]) {
    loadTodos();
  }

  Future<void> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('todos');

    if (data != null) {
      final List decoded = jsonDecode(data);
      emit(decoded.map((e) => Todo.fromMap(e)).toList());
    }
  }

  Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final data = jsonEncode(todos.map((e) => e.toMap()).toList());
    await prefs.setString('todos', data);
  }

  void addTodo(String title) {
    final newList = List<Todo>.from(state)..add(Todo(title: title));
    emit(newList);
    saveTodos(newList);
  }

  void deleteTodo(int index) {
    final newList = List<Todo>.from(state)..removeAt(index);
    emit(newList);
    saveTodos(newList);
  }

  void editTodo(int index, String newTitle) {
    final newList = List<Todo>.from(state);
    newList[index].title = newTitle;
    emit(newList);
    saveTodos(newList);
  }
}

class TodoModel extends Table{

  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 256)();
  TextColumn get description => text().withLength(min: 1, max: 256)();
  BoolColumn get done => boolean().withDefault(Constant(false))();

}

class Todo {
  String title;

  Todo({required this.title});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      title: map['title'],
    );
  }
}