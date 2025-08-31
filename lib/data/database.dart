import 'package:hive/hive.dart';

class ToDoDatabase{

  List toDoList = [];

  final _myBox = Hive.box('mybox');

  void createInitialData() {
    toDoList = [
      ["Make Tutorial", false],
      ["Do Exercise", false],
    ];
  }

  // load the data from db
  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  // update the db
  void updateDate() {
    _myBox.put("TODOLIST", toDoList);
  }

  // delete from db
}