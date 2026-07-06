import 'package:ecommerceapp/controller/orders/pending_controller.dart';
import 'package:ecommerceapp/core/class/handlingdataview.dart';
import 'package:ecommerceapp/view/widget/orders/cardorderslist.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PendingScreen extends StatelessWidget {
  const PendingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OrdersPendingController controller = Get.put(OrdersPendingController());
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: Container(
        margin: EdgeInsets.all(8.0),
        child: GetBuilder<OrdersPendingController>(
          builder:
              (context) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView.builder(
                  itemCount: controller.ordersPendingList.length,
                  itemBuilder: (context, i) {
                    return CardOrdersList(
                      listdata: controller.ordersPendingList[i],
                    );
                  },
                ),
              ),
        ),
      ),
    );
  }
}
