import 'package:ecommerceapp/controller/orders/archive_controller.dart';
import 'package:ecommerceapp/core/class/handlingdataview.dart';
import 'package:ecommerceapp/view/widget/orders/cardorderslist_archive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OrdersArchiveController controller = Get.put(OrdersArchiveController());
    return Scaffold(
      appBar: AppBar(title: const Text('Archive')),
      body: Container(
        margin: EdgeInsets.all(8.0),
        child: GetBuilder<OrdersArchiveController>(
          builder:
              (context) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView.builder(
                  itemCount: controller.ordersArchiveList.length,
                  itemBuilder: (context, i) {
                    return CardOrdersArchive(
                      listdata: controller.ordersArchiveList[i],
                    );
                  },
                ),
              ),
        ),
      ),
    );
  }
}
