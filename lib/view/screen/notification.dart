import 'package:ecommerceapp/controller/notification_controller.dart';
import 'package:ecommerceapp/core/class/handlingdataview.dart';
import 'package:ecommerceapp/core/constant/color.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:jiffy/jiffy.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    NotificationController controller = Get.put(NotificationController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notification',
          style: TextStyle(color: AppColor.primarycolor),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => await controller.getAllNotifications(),
        child: Container(
          padding: const EdgeInsets.all(10),
          child: GetBuilder<NotificationController>(
            builder: (controller) {
              return HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: ListView.builder(
                  itemCount: controller.data.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: Stack(
                        children: [
                          ListTile(
                            title: Text(
                              controller.data[index]['notification_title'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              controller.data[index]['notification_body'],
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                          Positioned(
                            right: 10,
                            top: 15,
                            child: Text(
                              Jiffy.parse(
                                "${controller.data[index]['notification_datetime']}",
                              ).fromNow(),
                              style: TextStyle(
                                color: AppColor.primarycolor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
