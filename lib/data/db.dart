import 'package:hive_flutter/hive_flutter.dart';

class DB {
  List todoList = [];
  // reference the box of main.dart here
  final _DB_Box = Hive.box("DB_Box");

  // run this method when the app is 1st time open
  void createInitialData() {
    todoList = [];
  }

  // load data from database
  void loadData() {
    todoList = _DB_Box.get("TODOLIST");
  }

  // Insert new data into database
  void updateData() {
    _DB_Box.put("TODOLIST", todoList);
  }
}
