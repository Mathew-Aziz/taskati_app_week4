import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:taskati_app_week4/core/helpers/navigation.dart';
import 'package:taskati_app_week4/core/widgets/main_button.dart';
import 'package:taskati_app_week4/features/Add%20Task/add_task_screen.dart';

import '../../../core/utils/colors.dart';
import '../../../core/utils/text_styles.dart';

class TodayHeader extends StatefulWidget {
  const TodayHeader({super.key});

  @override
  State<TodayHeader> createState() => _TodayHeaderState();
}

class _TodayHeaderState extends State<TodayHeader> {
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat.yMMMMd().format(selectedDate),
                    style: TextStyles.getTitleTextStyle(fontSize: 20),
                  ),
                  Text(
                    DateFormat.EEEE().format(selectedDate),
                    style: TextStyles.getTitleTextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            Gap(10),
            SizedBox(
              height: 50,
              width: 130,
              child: MainButton(
                onPressed: () {
                  pushTo(context, AddTaskScreen());
                },
                text: '+ Add Task',
                width: 150,
              ),
            ),
          ],
        ),
        Gap(15),
      ],
    );
  }
}
