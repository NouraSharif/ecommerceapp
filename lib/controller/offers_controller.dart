import 'package:ecommerceapp/controller/home_controller.dart';
import 'package:ecommerceapp/core/class/statusrequest.dart';
import 'package:ecommerceapp/core/functions/handlingdata.dart';
import 'package:ecommerceapp/data/datasource/remote/offers_data.dart';
import 'package:ecommerceapp/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';

class OffersController extends SearchItems {
  List<ItemsModel> offersList = [];
  //late StatusRequest statusRequest ;
  OffersData offersData = OffersData();

  getData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await offersData.getData();
    print("======================$response");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == "success") {
        offersList.clear();
        List data = response['data'];
        offersList.addAll(data.map((e) => ItemsModel.fromJson(e)));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getData();
    search = TextEditingController();
    super.onInit();
  }
}
