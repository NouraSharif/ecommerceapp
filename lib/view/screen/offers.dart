import 'package:ecommerceapp/controller/favorite/favorite_controller.dart';
import 'package:ecommerceapp/controller/offers_controller.dart';
import 'package:ecommerceapp/core/class/handlingdataview.dart';
import 'package:ecommerceapp/core/constant/routes.dart';
import 'package:ecommerceapp/data/model/itemsmodel.dart';
import 'package:ecommerceapp/view/screen/home.dart';
import 'package:ecommerceapp/view/widget/customappbar.dart';
import 'package:ecommerceapp/view/widget/offers/customlistitemsoffers.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class OffersView extends StatelessWidget {
  const OffersView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OffersController());
    Get.put(FavoriteController());
    return SafeArea(
      child: Scaffold(
        body: GetBuilder<OffersController>(
          builder: (controller) {
            return ListView(
              padding: EdgeInsets.all(15),
              children: [
                CustomAppBar(
                  titleappBar: "Find Product",
                  myController: controller.search,
                  onPressedSearch: () {
                    controller.onSearchItems();
                  },
                  onPressedfavorite: () {
                    Get.toNamed(AppRoute.myfavorite);
                  },
                  onChanged: (val) {
                    controller.checkSearch(val);
                  },
                ),
                SizedBox(height: 15),
                !controller.isSearch
                    ? HandlingDataView(
                      statusRequest: controller.statusRequest,
                      widget: ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: controller.offersList.length,
                        itemBuilder: (context, index) {
                          return CustomListItemsOffers(
                            itemsModel: controller.offersList[index],
                          );
                        },
                      ),
                    )
                    : ListSearchItems(
                      listSearchItems:
                          controller.searchItems
                              .map((e) => ItemsModel.fromJson(e))
                              .toList(),
                    ),
              ],
            );
          },
        ),
      ),
    );
  }
}
