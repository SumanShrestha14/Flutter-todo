import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo/components/popup.dart';
import 'package:todo/components/todotile.dart';
import 'package:todo/data/db.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final _DB_Box = Hive.box("DB_Box");
  DB db = DB();

  @override
  void initState() {
    // if this is the first time ever opening this app , then create default data
    if (_DB_Box.get("TODOLIST") == null) {
      db.createInitialData();
    } else {
      // data already exists
      db.loadData();
    }
    super.initState();
  }

  // text controller
  final _controller = TextEditingController();
  // List db.todoList = [];

  void checkBoxChanged(bool? val, int index) {
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.updateData();
  }

  void addNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return Popup(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: cancelTask,
        );
      },
    );
    // db.updateData();
  }

  void saveNewTask() {
    setState(() {
      db.todoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateData();
  }

  void cancelTask() {
    Navigator.of(context).pop();
    db.updateData();
  }

  void deleteTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
    });
    db.updateData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Center(child: Text("TODO", style: TextStyle(fontSize: 20))),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addNewTask,
        child: Icon(Icons.add),
      ),
      body: db.todoList.isNotEmpty
          ? ListView.builder(
              itemCount: db.todoList.length,
              itemBuilder: (context, index) {
                return TodoTile(
                  taskName: db.todoList[index][0],
                  isTaskCompleted: db.todoList[index][1],
                  onChanged: (val) => checkBoxChanged(val, index),
                  deleteFunction: (context) => deleteTask(index),
                );
              },
            )
          : Center(
              child: Text(
                "No task Added ",
                style: TextStyle(fontSize: 24, color: Colors.black),
              ),
            ),
    );
  }
}
