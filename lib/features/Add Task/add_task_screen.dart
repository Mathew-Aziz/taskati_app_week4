import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:taskati_app_week4/core/models/task_model.dart';
import 'package:taskati_app_week4/core/utils/text_styles.dart';
import 'package:taskati_app_week4/core/widgets/CustomTextField.dart';
import 'package:taskati_app_week4/core/widgets/main_button.dart';
import 'package:taskati_app_week4/features/Add%20Task/widgets/time_field_selection.dart';

import '../../core/helpers/dialogs.dart';
import '../../core/services/local_helper.dart';
import '../../core/utils/colors.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key, this.taskModel});
  final TaskModel? taskModel;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  var titleController = TextEditingController();
  var descriptionController = TextEditingController();
  var dateController = TextEditingController();
  var startTimeController = TextEditingController();
  var endTimeController = TextEditingController();

  int selectedColor = 0;

  var formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    titleController.text = widget.taskModel?.title ?? '';
    descriptionController.text = widget.taskModel?.description ?? '';
    dateController.text =
        widget.taskModel?.date ??
        DateFormat("yyyy-MM-dd").format(DateTime.now());
    startTimeController.text =
        widget.taskModel?.startTime ??
        DateFormat("hh:mm a").format(DateTime.now());
    endTimeController.text =
        widget.taskModel?.endTime ??
        DateFormat("hh:mm a").format(DateTime.now());
    selectedColor = widget.taskModel?.color ?? 0;
  }

  List<Color> colorsList = [
    AppColors.purpleColor,
    AppColors.orangeColor,
    AppColors.pinkColor,
  ];
  TimeOfDay startTime = TimeOfDay.now();
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: MainButton(
            text: "Create Task",
            width: double.infinity,
            onPressed: () {
              if (formKey.currentState!.validate()) {
                String id = '';
                if (widget.taskModel != null) {
                  id = widget.taskModel!.id;
                } else {
                  id = DateTime.now().millisecondsSinceEpoch.toString();
                }
                LocalHelper.cacheTask(
                  id,
                  TaskModel(
                    id: id,
                    title: titleController.text,
                    description: descriptionController.text,
                    date: dateController.text,
                    startTime: startTimeController.text,
                    endTime: endTimeController.text,
                    color: selectedColor,
                    isCompleted: false,
                  ),
                );
                Navigator.pop(context);
              }
            },
          ),
        ),
      ),
      appBar: AppBar(
        toolbarHeight: 80,
        centerTitle: true,
        title: Text(
          "Add Task",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Title", style: TextStyles.getBodyTextStyle()),
                Gap(6),
                CustomTextField(
                  text: "Enter title",
                  controller: titleController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      showErrorDialog(context, "please choose a title");
                    }
                  },
                ),
                Gap(6),
                Text("Description", style: TextStyles.getBodyTextStyle()),
                Gap(6),
                CustomTextField(
                  text: "Enter description",
                  controller: descriptionController,
                  maxLines: 3,
                ),
                Gap(6),
                Text("Date", style: TextStyles.getBodyTextStyle()),
                Gap(6),
                CustomTextField(
                  onTap: () async {
                    var selectedDate = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2050),
                    );
                    if (selectedDate != null) {
                      setState(() {
                        dateController.text = DateFormat(
                          "yyyy-MM-dd",
                        ).format(selectedDate);
                      });
                    }
                  },
                  suffixIcon: Icon(Icons.calendar_month),
                  isReadOnly: true,
                  controller: dateController,
                ),
                Gap(6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TimeFieldSelection(
                      controller: startTimeController,
                      text: 'Start Time',
                      onTap: () async {
                        var selectedStartTime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (selectedStartTime != null &&
                            selectedStartTime.isAfter(TimeOfDay.now())) {
                          setState(() {
                            startTimeController.text = selectedStartTime.format(
                              context,
                            );
                            startTime = selectedStartTime;
                          });
                        } else {
                          showErrorDialog(
                            context,
                            "Please choose a correct start time",
                          );
                        }
                      },
                    ),
                    Gap(10),
                    TimeFieldSelection(
                      controller: endTimeController,
                      text: 'End Time',
                      onTap: () async {
                        var selectedEndTime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );
                        if (selectedEndTime != null &&
                            selectedEndTime.isAfter(startTime)) {
                          setState(() {
                            endTimeController.text = selectedEndTime.format(
                              context,
                            );
                          });
                        } else {
                          showErrorDialog(
                            context,
                            'End time must be after start time',
                          );
                        }
                      },
                    ),
                  ],
                ),
                Gap(10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Color', style: TextStyles.getBodyTextStyle()),
                    Gap(6),
                    Row(
                      spacing: 6,
                      children: List.generate(colorsList.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedColor = index;
                            });
                          },
                          child: CircleAvatar(
                            backgroundColor: colorsList[index],
                            child: selectedColor == index
                                ? Icon(Icons.check, color: AppColors.whiteColor)
                                : null,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
