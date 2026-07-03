import 'package:ecommerceapp/controller/orders/pending_controller.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/route_manager.dart';

requestPremissionNotification() async {
  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
}

fcmConfig() {
  FirebaseMessaging.onMessage.listen((remoteMessage) {
    print("==============Notification=============");
    print("Notification Data = ${remoteMessage.data}");
    FlutterRingtonePlayer().playNotification();
    Get.snackbar(
      remoteMessage.notification!.title!,
      remoteMessage.notification!.body!,
    );
    refreshOrdersPage(remoteMessage.data);
  });
}

refreshOrdersPage(data) {
  print("==============Refresh Orders Page=============");
  print(Get.currentRoute);
  print(data['pagename']);
  OrdersPendingController controller = Get.find();
  if (Get.currentRoute == '/pending' &&
      data['pagename'] == 'refreshorderpending') {
    controller.resfreshOrders();
  }
}
