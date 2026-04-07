import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/routes.dart';

void main() async{
   await GetStorage.init(); // ✅ Initialize GetStorage before runApp
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.onboarding,

      getPages: AppRoutes.pages, // ✅ correct for GetX
    );
  }
}