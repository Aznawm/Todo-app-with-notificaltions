import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/controllers/task_data_controller.dart';
import 'package:getx/models/task.dart';
import 'package:getx/services/notification_services.dart';
import 'package:intl/intl.dart';

class TaskController extends GetxController {
  final titleController = TextEditingController();
  final noteController = TextEditingController();
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxString startTime = DateFormat("hh:mm a").format(DateTime.now()).obs;
  final RxString endTime = DateFormat("hh:mm a").format(DateTime.now()).obs;
  final RxInt selectedRemind = 5.obs;
  final RxString selectedRepeat = 'None'.obs;
  final RxInt selectedColor = 0.obs;
  final RxBool isUpdate = false.obs;
  Task? taskToUpdate;

  void validateData() async {
    if (titleController.text.isNotEmpty && noteController.text.isNotEmpty) {
      // Check if the reminder time is in the future
      final reminderTime = _calculateReminderTime(_createTaskFromControllers());
      if (reminderTime.isBefore(DateTime.now())) {
        Get.snackbar(
          "Invalid Time",
          "Cannot schedule reminders for past dates!",
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.white,
          colorText: Colors.red,
          icon: const Icon(Icons.warning_amber_rounded, color: Colors.red),
        );
        return;
      }

      if (isUpdate.value) {
        await _updateTaskInDb();
      } else {
        await _addTaskToDb();
      }
      titleController.clear();
      noteController.clear();
      resetMode();
      Get.back();
    } else {
      Get.snackbar(
        "Required",
        "All fields are required!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.white,
        colorText: Colors.red,
        icon: const Icon(Icons.warning_amber_rounded, color: Colors.red),
      );
    }
  }

  Task _createTaskFromControllers() {
    return Task(
      id: isUpdate.value ? taskToUpdate!.id : null,
      title: titleController.text,
      note: noteController.text,
      date: DateFormat.yMd().format(selectedDate.value),
      isCompleted: isUpdate.value ? taskToUpdate!.isCompleted : false,
      startTime: startTime.value,
      endTime: endTime.value,
      remind: selectedRemind.value,
      repeat: selectedRepeat.value,
      color: selectedColor.value,
    );
  }

  Future<void> _addTaskToDb() async {
    Task newTask = _createTaskFromControllers();
    int taskId = await Get.find<TaskDataController>().addTask(newTask);

    // Schedule notification
    await Get.find<NotificationService>().scheduleNotification(
      id: taskId,
      title: newTask.title,
      body: 'Reminder: ${newTask.note}',
      scheduledTime: _calculateReminderTime(newTask),
    );
  }

  Future<void> _updateTaskInDb() async {
    Task updatedTask = _createTaskFromControllers();
    await Get.find<TaskDataController>().updateTask(updatedTask);

    // Update notification
    await Get.find<NotificationService>().cancelNotification(updatedTask.id!);
    await Get.find<NotificationService>().scheduleNotification(
      id: updatedTask.id!,
      title: updatedTask.title,
      body: 'Reminder: ${updatedTask.note}',
      scheduledTime: _calculateReminderTime(updatedTask),
    );
  }

  void setUpdateMode(Task task) {
    isUpdate.value = true;
    taskToUpdate = task;
    titleController.text = task.title;
    noteController.text = task.note;
    selectedDate.value = DateFormat.yMd().parse(task.date);
    startTime.value = task.startTime;
    endTime.value = task.endTime;
    selectedRemind.value = task.remind;
    selectedRepeat.value = task.repeat;
    selectedColor.value = task.color;
  }

  void resetMode() {
    isUpdate.value = false;
    taskToUpdate = null;
  }

  DateTime _calculateReminderTime(Task task) {
    try {
      // Parse the date and start time
      final dateTimeString = '${task.date} ${task.startTime}';
      print('Parsing date string: "$dateTimeString"');
      DateTime taskDateTime = DateFormat(
        'MM/dd/yyyy hh:mm a',
      ).parse(dateTimeString);
      // Subtract the remind minutes
      final reminderTime = taskDateTime.subtract(
        Duration(minutes: task.remind),
      );
      print(
        'Task: ${task.title}, DateTime: $taskDateTime, Reminder: $reminderTime',
      );
      return reminderTime;
    } catch (e) {
      print('Error parsing date/time for task ${task.title}: $e');
      // Return a time 1 hour from now as fallback
      return DateTime.now().add(const Duration(hours: 1));
    }
  }
}
