import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:getx/components/button.dart';
import 'package:getx/components/task_tile.dart';
import 'package:getx/controllers/task_data_controller.dart';
import 'package:getx/models/task.dart';
import 'package:getx/screens/task_page.dart';
import 'package:getx/services/notification_services.dart';
// import 'package:getx/themes/light_theme.dart';
import 'package:getx/themes/text_styles.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../controllers/task_controller.dart';
import '../controllers/theme_controller.dart';
// Import the service

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _selectedDate = DateTime.now();
  final ThemeController _themeController = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: _themeController.toggleTheme,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                'https://avatars.githubusercontent.com/u/583231?v=4',
              ),
              radius: 15,
            ),
          ),
        ],
      ),
      body: Column(
        //Task Bar
        children: [
          Container(
            margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat.yMMMMd().format(DateTime.now()),
                        style: subHeadingStyle,
                      ),
                      Text('Today', style: headingStyle),
                    ],
                  ),
                ),
                MyButton(
                  label: "+Add Task",
                  onTap: () async {
                    await Get.to(() => TaskPage());
                  },
                ),
              ],
            ),
          ),

          //Date widget
          Container(
            margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
            child: DatePicker(
              DateTime.now(),
              height: 100,
              width: 80,
              initialSelectedDate: DateTime.now(),

              selectionColor: Get.theme.colorScheme.primary,
              selectedTextColor: Colors.white,

              dateTextStyle: GoogleFonts.lato(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),

              dayTextStyle: GoogleFonts.lato(fontSize: 12, color: Colors.grey),

              monthTextStyle: GoogleFonts.lato(
                fontSize: 12,
                color: Colors.grey,
              ),
              onDateChange: (date) {
                _selectedDate = date;
              },
            ),
          ),
          SizedBox(height: 20),
          //Tasks
          _showTasks(_selectedDate),
        ],
      ),
    );
  }
}

Expanded _showTasks(DateTime selectedDate) {
  return Expanded(
    child: Obx(() {
      final controller = Get.find<TaskDataController>();

      if (controller.taskList.isEmpty) {
        return const Center(child: Text("No tasks yet"));
      }

      return ListView.builder(
        itemCount: controller.taskList.length,
        itemBuilder: (context, index) {
          Task task = controller.taskList[index];

          if (task.repeat == 'Daily') {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          _showBottomSheet(context, task);
                        },
                        child: TaskTile(task),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          if (task.date == DateFormat.yMd().format(selectedDate)) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 375),
              child: SlideAnimation(
                verticalOffset: 50.0,
                child: FadeInAnimation(
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          _showBottomSheet(context, task);
                        },
                        child: TaskTile(task),
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else {
            return Container();
          }
        },
      );
    }),
  );
}

void _showBottomSheet(BuildContext context, Task task) {
  Get.bottomSheet(
    Container(
      padding: const EdgeInsets.only(top: 4),
      height: task.isCompleted == true
          ? MediaQuery.of(context).size.height * 0.30
          : MediaQuery.of(context).size.height * 0.38,
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.grey[800] : Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 6,
              width: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Get.isDarkMode ? Colors.grey[600] : Colors.grey[300],
              ),
            ),
            const SizedBox(height: 10),
            task.isCompleted == false
                ? _bottomSheetButton(
                    label: "Task Completed",
                    onTap: () async {
                      task.isCompleted =
                          true; // Fixed: assignment instead of comparison
                      Get.find<TaskDataController>().markTaskCompleted(
                        task.id!,
                      );
                      Get.back();
                      await Get.find<NotificationService>().show(
                        id: 0,
                        title: 'GetX Notification',
                        body: 'Task "${task.title}" has been completed',
                      );
                    },
                    clr: Colors.deepPurple,
                    context: context,
                  )
                : Container(),
            _bottomSheetButton(
              label: "Edit Task",
              onTap: () async {
                Get.back();
                Get.find<TaskController>().setUpdateMode(task);
                await Get.to(() => TaskPage(task: task));
              },
              clr: Colors.blue[300]!,
              context: context,
            ),
            _bottomSheetButton(
              label: "Delete Task",
              onTap: () async {
                Get.find<TaskDataController>().delete(task);
                Get.back();
                await Get.find<NotificationService>().show(
                  id: 0,
                  title: 'GetX Notification',
                  body: 'Task "${task.title}" has been deleted',
                );
              },
              clr: Colors.red[300]!,
              context: context,
            ),
            const SizedBox(height: 10),
            _bottomSheetButton(
              label: "Close",
              onTap: () {
                Get.back();
              },
              clr: Colors.white,
              isClose: true,
              context: context,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    ),
  );
}

GestureDetector _bottomSheetButton({
  required String label,
  required Function()? onTap,
  required Color clr,
  bool isClose = false,
  required BuildContext context,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      height: 55,
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: isClose == true
              ? (Get.isDarkMode ? Colors.grey[600]! : Colors.grey[300]!)
              : clr,
        ),
        borderRadius: BorderRadius.circular(20),
        color: isClose == true ? Colors.transparent : clr,
      ),
      child: Center(
        child: Text(
          label,
          style: isClose
              ? titleStyle
              : titleStyle.copyWith(color: Colors.white),
        ),
      ),
    ),
  );
}

      // Center(
      //   child: ElevatedButton(
      //     child: const Text('Show Notification'),
      //     onPressed: () async {
      //       // Use the service to show a notification
      //       await Get.find<NotificationService>().show(
      //         id: 0,
      //         title: 'GetX Notification',
      //         body: 'This is a test notification from GetX app',
      //       );
      //     },
      //   ),
      // ),