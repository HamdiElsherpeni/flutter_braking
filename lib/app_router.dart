import 'package:compleate_project/constsnt/strings.dart';
import 'package:compleate_project/presentation/screens/charecterise_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case caractersScreen:
        return MaterialPageRoute(builder: (_) => CharecteriseScreen());
    }
  }
}
