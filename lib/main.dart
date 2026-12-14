import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mid_exam/constants/app_theme.dart';
import 'package:mid_exam/screens/home_screen.dart';
import 'package:mid_exam/view_models/init_getit.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    _,
  ) async {
    setUpGetIt();
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Category', home: HomeScreen(),);
  }
}
