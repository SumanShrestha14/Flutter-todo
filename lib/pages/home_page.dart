import 'package:flutter/material.dart';
import 'package:todo/components/popup.dart';
import 'package:todo/components/todotile.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // text controller
  final _controller = TextEditingController();
  List todoList = [];

  void checkBoxChanged(bool? val, int index) {
    setState(() {
      todoList[index][1] = !todoList[index][1];
    });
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
  }

  void saveNewTask() {
    setState(() {
      todoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
  }

  void cancelTask() {
    Navigator.of(context).pop();
  }

  void deleteTask(int index) {
    setState(() {
      todoList.removeAt(index);
    });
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
      body: todoList.isNotEmpty
          ? ListView.builder(
              itemCount: todoList.length,
              itemBuilder: (context, index) {
                return TodoTile(
                  taskName: todoList[index][0],
                  isTaskCompleted: todoList[index][1],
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
