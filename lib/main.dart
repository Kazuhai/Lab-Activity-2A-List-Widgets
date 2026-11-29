import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vicente_application_1/constants.dart';
import 'package:vicente_application_1/screens/newsfeed_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: appName,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: appPrimary,
              primary: appPrimary,
              secondary: appSecondary,
            ),
            scaffoldBackgroundColor: appBackground,
          ),
          initialRoute: '/newsfeed',
          routes: {'/newsfeed': (context) => const NewsfeedScreen()},
        );
      },
    );
  }
}
