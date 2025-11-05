import 'package:flutter/material.dart';
import 'package:studyflow/core/config/hive_config.dart';
import 'package:studyflow/myapp.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

await HiveConfig.init();

  runApp(const MyApp());
}