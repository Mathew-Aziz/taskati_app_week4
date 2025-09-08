import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:taskati_app_week4/features/home/widgets/task_builder.dart';
import 'package:taskati_app_week4/features/home/widgets/home_header.dart';
import 'package:taskati_app_week4/features/home/widgets/today_header.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SafeArea(
          child: Column(
            children: [
              HomeHeader(),
              Gap(15),
              TodayHeader(),
              Gap(15),
              TaskBuilder(),
            ],
          ),
        ),
      ),
    );
  }
}
