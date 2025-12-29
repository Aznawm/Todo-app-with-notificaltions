import "package:flutter/material.dart";
import 'package:get/get.dart';
import 'package:getx/components/button.dart';
import 'package:getx/components/color_picker.dart';
import 'package:getx/components/input_field.dart';
import 'package:getx/models/task.dart';
import 'package:getx/services/notification_services.dart';
import '../controllers/task_controller.dart';
import 'package:intl/intl.dart';

class TaskPage extends StatefulWidget {
  final Task? task;
  const TaskPage({super.key, this.task});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  final TaskController taskController = Get.find<TaskController>();

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      taskController.setUpdateMode(widget.task!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(taskController.isUpdate.value ? 'Edit Task' : 'Task Page'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            taskController.resetMode();
            Get.back();
          },
        ),
        actions: [
          // ... (rest of actions)
          // Obx(
          //   () => Text(
          //     taskController.isUpdate.value ? 'Edit Task' : 'Add Task',
          //     style: Get.theme.textTheme.headlineMedium,
          //   ),
          // ),
          // // ...
          // Obx(
          //   () => MyButton(
          //     label: taskController.isUpdate.value
          //         ? "Update Task"
          //         : "Create Task",
          //     onTap: () async {
          //       taskController.validateData();
          //       await Get.find<NotificationService>().show(
          //         id: 0,
          //         title: 'GetX Notification',
          //         body: taskController.isUpdate.value
          //             ? 'Task Updated'
          //             : 'New Task Added',
          //       );
          //     },
          //   ),
          // ),
          Container(
            margin: const EdgeInsets.only(right: 8.0, left: 8.0),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://avatars.githubusercontent.com/u/583231?v=4',
              ),
              radius: 15,
            ),
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                taskController.isUpdate.value ? 'Edit Task' : 'Add Task',
                style: Get.theme.textTheme.headlineMedium,
              ),
              SizedBox(height: 10),
              MyInputField(
                title: 'Title',
                hint: 'Enter your title here',
                controller: taskController.titleController,
              ),
              MyInputField(
                title: 'Note',
                hint: 'Enter your note here',
                controller: taskController.noteController,
              ),
              MyInputField(
                title: 'Date',
                hint: DateFormat.yMd().format(
                  taskController.selectedDate.value,
                ),
                controller: TextEditingController(),
                widget: IconButton(
                  icon: const Icon(
                    Icons.calendar_today_outlined,
                    color: Colors.grey,
                  ),

                  //function for date selection
                  onPressed: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: taskController.selectedDate.value,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2101),
                    );
                    if (pickedDate != null) {
                      setState(() {
                        taskController.selectedDate.value = pickedDate;
                      });
                    }
                  },
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: MyInputField(
                      title: 'Start Date',
                      hint: taskController.startTime.value,
                      controller: TextEditingController(),
                      widget: IconButton(
                        icon: const Icon(
                          Icons.access_time_rounded,
                          color: Colors.grey,
                        ),
                        onPressed: () async {
                          TimeOfDay? pickedTime = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.fromDateTime(DateTime.now()),
                          );
                          if (pickedTime != null) {
                            setState(() {
                              taskController.startTime.value = pickedTime
                                  .format(context);
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: MyInputField(
                      title: 'End Date',
                      hint: taskController.endTime.value,
                      controller: TextEditingController(),
                      widget: IconButton(
                        icon: const Icon(
                          Icons.access_time_rounded,
                          color: Colors.grey,
                        ),
                        onPressed: () async {
                          TimeOfDay? pickedTime = await showTimePicker(
                            context: context,
                            initialTime: TimeOfDay.fromDateTime(DateTime.now()),
                          );
                          if (pickedTime != null) {
                            setState(() {
                              taskController.endTime.value = pickedTime.format(
                                context,
                              );
                            });
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
              MyInputField(
                title: 'Reminder',
                hint: '${taskController.selectedRemind.value} minutes early',
                controller: TextEditingController(),
                widget: DropdownButton<int>(
                  value: taskController.selectedRemind.value,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                  iconSize: 32,
                  elevation: 4,
                  style: const TextStyle(color: Colors.grey),
                  underline: Container(height: 0),
                  onChanged: (int? newValue) {
                    setState(() {
                      taskController.selectedRemind.value = newValue!;
                    });
                  },
                  items: [5, 10, 15, 20].map<DropdownMenuItem<int>>((
                    int value,
                  ) {
                    return DropdownMenuItem<int>(
                      value: value,
                      child: Text(value.toString()),
                    );
                  }).toList(),
                ),
              ),
              MyInputField(
                title: 'Repeat',
                hint: taskController.selectedRepeat.value,
                controller: TextEditingController(),
                widget: DropdownButton<String>(
                  value: taskController.selectedRepeat.value,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                  iconSize: 32,
                  elevation: 4,
                  style: const TextStyle(color: Colors.grey),
                  underline: Container(height: 0),
                  onChanged: (String? newValue) {
                    setState(() {
                      taskController.selectedRepeat.value = newValue!;
                    });
                  },
                  items: ['None', 'Daily', 'Weekly', 'Monthly']
                      .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      })
                      .toList(),
                ),
              ),

              SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Color"),
                      SizedBox(height: 8),
                      ColorPickerWidget(),
                    ],
                  ),
                  SizedBox(height: 18),
                  Obx(
                    () => MyButton(
                      label: taskController.isUpdate.value
                          ? "Update Task"
                          : "Create Task",
                      onTap: () async {
                        taskController.validateData();
                        await Get.find<NotificationService>().show(
                          id: 0,
                          title: 'GetX Notification',
                          body: taskController.isUpdate.value
                              ? 'Task Updated'
                              : 'New Task Added',
                        );
                      },

                      // Handle task creation/update
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
