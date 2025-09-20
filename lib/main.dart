
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:provider/provider.dart';
import 'core/utilis/app_routers.dart';



void main() async {

  runApp(
      const MyApp() // Wrap your app
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
        return MaterialApp.router(
          routerConfig: AppRouters.router,
          debugShowCheckedModeBanner: false,

        );
      }
  }


