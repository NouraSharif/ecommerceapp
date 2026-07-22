import 'package:ecommerceapp/controller/orders/pending_controller.dart';
import 'package:ecommerceapp/core/constant/color.dart';
import 'package:ecommerceapp/core/constant/routes.dart';
import 'package:ecommerceapp/data/model/ordersmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:jiffy/jiffy.dart';

class CardOrdersList extends GetView<OrdersPendingController> {
  final OrdersModel listdata;
  const CardOrdersList({super.key, required this.listdata});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8.0),
      child: Container(
        height: 240,
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Order Number :#${listdata.ordersId} ",
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 130, 129, 129),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Text(
                  "${Jiffy.parse(listdata.ordersDatetime!).fromNow()} ",
                  style: TextStyle(
                    color: AppColor.primarycolor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Text(
              "Order Type : ${controller.printOrderType(listdata.ordersType!)} ",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "Order Price : ${listdata.ordersPrice} \$",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "Delivery Price : ${listdata.ordersPricedelivery} \$",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "Payment Method : ${controller.printPaymentMethod(listdata.ordersPaymentmethod!)} ",
              style: TextStyle(fontSize: 16),
            ),
            Text(
              "Order Status : ${controller.printOrderStatus(listdata.ordersStatus!)} ",
              style: TextStyle(fontSize: 16),
            ),
            Divider(),
            Row(
              children: [
                Text(
                  "Total Price : ${listdata.ordersTotalprice} \$",
                  style: TextStyle(
                    color: AppColor.primarycolor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                MaterialButton(
                  color: AppColor.primarycolor,
                  textColor: Colors.white,
                  onPressed: () {
                    Get.toNamed(
                      AppRoute.ordersDetails,
                      arguments: {"ordersModel": listdata},
                    );
                  },
                  child: Text('Details'),
                ),
                if (listdata.ordersStatus! == 0) ...[
                  Spacer(),
                  MaterialButton(
                    color: AppColor.primarycolor,
                    textColor: Colors.white,
                    onPressed: () {
                      controller.deleteOrder(listdata.ordersId.toString());
                    },
                    child: Text('Detlete'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
