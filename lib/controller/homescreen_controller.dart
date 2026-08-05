import 'package:ecommerceapp/view/screen/home.dart';
import 'package:ecommerceapp/view/screen/notification.dart';
import 'package:ecommerceapp/view/screen/offers.dart';
import 'package:ecommerceapp/view/screen/settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

abstract class HomeScreen extends GetxController {
  changePage(int value);
}

class HomeScreenControllerImp extends HomeScreen {
  int currentpage = 0;
  List<Widget> listpage = [
    HomePage(),
    NotificationScreen(),
    OffersView(),
    SettingsPage(),
  ];

  List buttonappbar = [
    {"home": Icon(Icons.home)},
    {"notifications": Icon(Icons.notifications_active_outlined)},
    {"offers": Icon(Icons.offline_bolt_outlined)},
    {"settings": Icon(Icons.settings)},
  ];

  @override
  changePage(value) {
    currentpage = value;
    update();
  }
}
