import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx/controllers/task_controller.dart';
import 'package:getx/themes/colors.dart';

class ColorPickerWidget extends StatelessWidget {
  const ColorPickerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskController controller = Get.find<TaskController>();
    return Obx(() {
      return Wrap(
        children: List<Widget>.generate(taskColors.length, (int index) {
          return GestureDetector(
            onTap: () => controller.selectedColor.value = index,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: taskColors[index],
                child: controller.selectedColor.value == index
                    ? const Icon(Icons.check, color: Colors.white, size: 16)
                    : null,
              ),
            ),
          );
        }),
      );
    });
  }
}
