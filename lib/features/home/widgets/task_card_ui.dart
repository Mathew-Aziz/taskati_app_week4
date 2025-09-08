import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/models/task_model.dart';
import '../../../core/utils/colors.dart';
import '../../../core/utils/text_styles.dart';

class TaskCardUI extends StatelessWidget {
  TaskCardUI({
    super.key,
    required this.task,
    required this.onComplete,
    required this.onDelete,
  });
  final TaskModel task;
  final Function() onComplete;
  final Function() onDelete;
  List<Color> colorsList = [
    AppColors.purpleColor,
    AppColors.orangeColor,
    AppColors.pinkColor,
  ];

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: UniqueKey(),
      onDismissed: (direction) {
        if (direction == DismissDirection.startToEnd) {
          onComplete();
        } else {
          onDelete();
        }
      },
      secondaryBackground: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.red,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.delete, color: AppColors.whiteColor),
            Gap(5),
            Text(
              'Delete',
              style: TextStyles.getBodyTextStyle(color: AppColors.whiteColor),
            ),
          ],
        ),
      ),
      background: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.green,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(Icons.check, color: AppColors.whiteColor),
            Gap(5),
            Text(
              'Complete',
              style: TextStyles.getBodyTextStyle(color: AppColors.whiteColor),
            ),
          ],
        ),
      ),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10),
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: task.isCompleted ? Colors.green : colorsList[task.color],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.getTitleTextStyle(
                      color: AppColors.whiteColor,
                    ),
                  ),
                  Gap(6),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_rounded,
                        color: AppColors.whiteColor,
                      ),
                      Gap(5),
                      Text(
                        "${task.startTime} - ${task.endTime}",
                        style: TextStyles.getSubTitleTextStyle(
                          fontSize: 14,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ],
                  ),
                  Gap(6),
                  if (task.description.isEmpty == false)
                    Text(
                      task.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyles.getBodyTextStyle(
                        color: AppColors.whiteColor,
                      ),
                    ),
                ],
              ),
            ),
            Gap(8),
            Container(width: 1, height: 70, color: AppColors.whiteColor),
            Gap(10),
            RotatedBox(
              quarterTurns: 3,
              child: Text(
                task.isCompleted ? "DONE" : "TODO",
                style: TextStyles.getBodyTextStyle(
                  color: AppColors.whiteColor,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
