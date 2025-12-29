import 'package:get/get.dart';
import 'package:getx/db/db_helper.dart';
import 'package:getx/models/task.dart';
import 'package:getx/services/notification_services.dart';

class TaskDataController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    getTasks();
  }

  var taskList = <Task>[].obs;

  Future<int> addTask(Task task) async {
    int value = await DBHelper.insertTask(task);
    taskList.add(task);
    getTasks();
    return value;
  }

  //getting the data from the database
  void getTasks() async {
    List<Map<String, dynamic>> tasks = await DBHelper.query();
    taskList.assignAll(tasks.map((data) => Task.fromJson(data)).toList());
  }

  void delete(Task task) async {
    await DBHelper.delete(task);
    await Get.find<NotificationService>().cancelNotification(task.id!);
    getTasks();
  }

  void markTaskCompleted(int id) async {
    await DBHelper.markTaskCompleted(id);
    await Get.find<NotificationService>().cancelNotification(id);
    getTasks();
  }

  Future<void> updateTask(Task task) async {
    await DBHelper.updateTask(task);
    getTasks();
  }
}
