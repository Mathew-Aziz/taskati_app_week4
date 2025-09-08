import 'package:hive/hive.dart';

import '../models/task_model.dart';

class LocalHelper {
  static late Box userBox;
  static late Box<TaskModel> taskBox;

  static String kUserBox = 'user';
  static String kTaskBox = 'task';

  static String kName = 'name';
  static String kImage = 'image';
  static String kIsUpload = 'isUpload';
  static String kIsDark = 'isDark';

  static Future<void> init() async {
    Hive.registerAdapter<TaskModel>(TaskModelAdapter());
    await Hive.openBox(kUserBox);
    await Hive.openBox<TaskModel>(kTaskBox);
    userBox = Hive.box(kUserBox);
    taskBox = Hive.box(kTaskBox);
  }

  static cacheData(String key, dynamic value) async {
    await userBox.put(key, value);
  }

  static cacheTask(String key, TaskModel task) async {
    await taskBox.put(key, task);
  }

  static getData(String key) {
    return userBox.get(key);
  }

  static getTask(String key) {
    return taskBox.get(key);
  }
}
