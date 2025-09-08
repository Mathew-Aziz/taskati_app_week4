import 'dart:developer';

import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:intl/intl.dart';
import 'package:taskati_app_week4/core/models/task_model.dart';
import 'package:taskati_app_week4/core/services/local_helper.dart';
import 'package:taskati_app_week4/core/utils/colors.dart';
import 'package:taskati_app_week4/features/home/widgets/task_card_ui.dart';

import '../../../core/utils/text_styles.dart';

class TaskBuilder extends StatefulWidget {
  const TaskBuilder({super.key});

  @override
  State<TaskBuilder> createState() => _TaskBuilderState();
}

class _TaskBuilderState extends State<TaskBuilder> {
  String selectedDate = DateFormat("yyyy-MM-dd").format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          DatePicker(
            DateTime.now(),
            height: 100,
            width: 80,
            initialSelectedDate: DateTime.now(),
            selectionColor: AppColors.purpleColor,
            selectedTextColor: AppColors.whiteColor,
            dayTextStyle: TextStyles.getSubTitleTextStyle(),
            monthTextStyle: TextStyles.getSubTitleTextStyle(),
            dateTextStyle: TextStyles.getBodyTextStyle(
              fontWeight: FontWeight.w600,
            ),
            onDateChange: (date) {
              setState(() {
                selectedDate = DateFormat("yyyy-MM-dd").format(date);
              });
            },
          ),
          Gap(15),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: LocalHelper.taskBox.listenable(),
              builder: (context, box, child) {
                List<TaskModel> tasks = [];
                for (var model in box.values) {
                  if (model.date == selectedDate) {
                    tasks.add(model);
                  }
                }
                if (tasks.isEmpty) {
                  return Center(
                    child: Text(
                      'No tasks for this day',
                      style: TextStyles.getTitleTextStyle(),
                    ),
                  );
                }
                return ListView.separated(
                  physics: BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return TaskCardUI(
                      task: tasks[index],
                      onComplete: () {
                        box.put(
                          tasks[index].id,
                          tasks[index].copyWith(isCompleted: true),
                        );
                      },
                      onDelete: () {
                        box.delete(tasks[index].id);
                      },
                    );
                  },
                  separatorBuilder: (context, index) => Gap(10),
                  itemCount: tasks.length,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
