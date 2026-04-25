import 'package:flutter/material.dart';
import 'package:weather_app/app.dart';
import 'package:weather_app/core/di/injection_container.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const App());
}
