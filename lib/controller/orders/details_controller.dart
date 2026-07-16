import 'dart:async';
import 'package:ecommerceapp/core/class/statusrequest.dart';
import 'package:ecommerceapp/core/functions/handlingdata.dart';
import 'package:ecommerceapp/data/datasource/remote/orders/details_data.dart';
import 'package:ecommerceapp/data/model/ordersdetailsmodel.dart';
import 'package:ecommerceapp/data/model/ordersmodel.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrdersDetailsController extends GetxController {
  late OrdersModel ordersModel;

  OrdersDetailsData ordersDetailsData = OrdersDetailsData();
  late StatusRequest statusRequest;

  final List<OrdersDetailsModel> data = [];

  double totalprice = 0.0;
  int totalcount = 0;

  Completer<GoogleMapController> controllergooglemap =
      Completer<GoogleMapController>();

  late CameraPosition cameraPosition;
  List<Marker> marker = [];

  initialData() {
    if (ordersModel.ordersType == 0) {
      cameraPosition = CameraPosition(
        target: LatLng(ordersModel.addressLat!, ordersModel.addressLong!),
        zoom: 14.4746,
      );
      marker.add(
        Marker(
          markerId: MarkerId("1"),
          position: LatLng(ordersModel.addressLat!, ordersModel.addressLong!),
        ),
      );
    }
  }

  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await ordersDetailsData.ordersDetails(
      ordersModel.ordersId!.toString(),
    );
    print("response==========================$response");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        List dataresponse = response['data'];
        data.addAll(dataresponse.map((e) => OrdersDetailsModel.fromJson(e)));
      }
    } else {
      StatusRequest.emptydata;
    }
    update();
  }

  @override
  onInit() {
    super.onInit();
    ordersModel = Get.arguments['ordersModel'];
    initialData();
    getData();
  }
}
