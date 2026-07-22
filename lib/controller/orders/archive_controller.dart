import 'package:ecommerceapp/core/class/statusrequest.dart';
import 'package:ecommerceapp/core/functions/handlingdata.dart';
import 'package:ecommerceapp/core/services/services.dart';
import 'package:ecommerceapp/data/datasource/remote/orders/archive_data.dart';
import 'package:ecommerceapp/data/model/ordersmodel.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class OrdersArchiveController extends GetxController {
  OrdersArchiveData ordersArchive = OrdersArchiveData();

  MyServices myservices = Get.find();
  late StatusRequest statusRequest;
  List<OrdersModel> ordersArchiveList = [];

  String printOrderType(int val) {
    if (val == 0) {
      return "recive";
    } else {
      return "delivery";
    }
  }

  String printPaymentMethod(int val) {
    if (val == 0) {
      return "Cash On Delivery";
    } else {
      return "Payment Card";
    }
  }

  String printOrderStatus(int val) {
    if (val == 0) {
      return "Archive approval";
    } else if (val == 1) {
      return "The order is being prepare";
    } else if (val == 2) {
      return "Ready To Picked up by delivery man";
    } else if (val == 3) {
      return "On the way";
    } else {
      return "archive";
    }
  }

  getOrders() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await ordersArchive.ordersArchive(
      myservices.sharedPreferences.getString("id")!,
    );
    print("======================$response");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        ordersArchiveList.clear();
        List data = response['data'];
        ordersArchiveList.addAll(data.map((e) => OrdersModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    super.onInit();
    getOrders();
  }
}
