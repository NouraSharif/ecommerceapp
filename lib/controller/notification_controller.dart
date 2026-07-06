import 'package:ecommerceapp/core/class/statusrequest.dart';
import 'package:ecommerceapp/core/functions/handlingdata.dart';
import 'package:ecommerceapp/core/services/services.dart';
import 'package:ecommerceapp/data/datasource/remote/notification_data.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class NotificationController extends GetxController {
  MyServices myServices = Get.find();
  NotificationData notificationData = NotificationData();

  late StatusRequest statusRequest;

  List data = [];

  getAllNotifications() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await notificationData.getAllNotifications(
      myServices.sharedPreferences.getString("id")!,
    );
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status'] == "success") {
        data.clear();
        data.addAll(response['data']);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getAllNotifications();
    super.onInit();
  }

  /// Refresh notifications when the screen is opened.
}
