import 'package:ecommerceapp/controller/orders/details_controller.dart';
import 'package:ecommerceapp/core/class/handlingdataview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ecommerceapp/core/constant/color.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class OrdersDetails extends StatelessWidget {
  const OrdersDetails({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersDetailsController());
    return Scaffold(
      appBar: AppBar(title: const Text('Orders Details')),
      body: Container(
        padding: EdgeInsets.all(10.0),
        child: GetBuilder<OrdersDetailsController>(
          builder:
              (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 5.0,
                        ),
                        child: Column(
                          children: [
                            Table(
                              children: [
                                TableRow(
                                  children: [
                                    Text(
                                      'Item',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primarycolor,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Text(
                                      'Quantity',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primarycolor,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    Text(
                                      'Price',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.primarycolor,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                                ...List.generate(
                                  controller.data.length,
                                  (index) => TableRow(
                                    children: [
                                      Center(
                                        child: Text(
                                          controller.data[index].itemsName!,
                                          style: TextStyle(fontSize: 18),
                                        ),
                                      ),
                                      Center(
                                        child: Text(
                                          "${controller.data[index].countitems}",
                                          style: TextStyle(fontSize: 18),
                                        ),
                                      ),
                                      Center(
                                        child: Text(
                                          '${controller.data[index].itemsprice}\$',
                                          style: TextStyle(fontSize: 18),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Total: ${controller.ordersModel.ordersTotalprice}\$',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColor.secondaryColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (controller.ordersModel.ordersType == 0)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: ListTile(
                            title: Text(
                              "Shipping Address :",
                              style: TextStyle(
                                color: AppColor.primarycolor,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            subtitle: Text(
                              '${controller.ordersModel.addressCity} ${controller.ordersModel.addressStreet}',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    if (controller.ordersModel.ordersType == 0)
                      Card(
                        child: Container(
                          height: 400,
                          width: double.infinity,
                          padding: EdgeInsets.all(15.0),

                          child: GoogleMap(
                            mapType: MapType.normal,
                            initialCameraPosition: controller.cameraPosition,
                            onMapCreated: (GoogleMapController controllermap) {
                              controller.controllergooglemap.complete(
                                controllermap,
                              );
                            },
                            markers: controller.marker.toSet(),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
        ),
      ),
    );
  }
}
