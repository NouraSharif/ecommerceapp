import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerceapp/controller/favorite/favorite_controller.dart';
import 'package:ecommerceapp/controller/offers_controller.dart';
import 'package:ecommerceapp/core/constant/color.dart';
import 'package:ecommerceapp/core/constant/imageasset.dart';
import 'package:ecommerceapp/data/model/itemsmodel.dart';
import 'package:ecommerceapp/linkapi.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';

class CustomListItemsOffers extends GetView<OffersController> {
  final ItemsModel itemsModel;
  const CustomListItemsOffers({super.key, required this.itemsModel});

  @override
  Widget build(BuildContext context) {
    FavoriteController controllerfav = Get.find();
    return InkWell(
      onTap: () {
        // controller.goToProductDetails(itemsModel);
      },
      child: Stack(
        children: [
          Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 11.0),
                  child: Hero(
                    tag: itemsModel.itemsId!,
                    child: Builder(
                      builder: (context) {
                        print("IMAGE NAME: ${itemsModel.itemsImage}");
                        print(
                          "FULL URL: ${AppLink.images}/${itemsModel.itemsImage}",
                        );
                        return CachedNetworkImage(
                          imageUrl:
                              "${AppLink.images}/${itemsModel.itemsImage}",
                          fit: BoxFit.fill,
                          width: double.infinity,
                          height: 150,
                          errorWidget:
                              (context, url, error) => Icon(Icons.error),
                          placeholder:
                              (context, url) =>
                                  Center(child: CircularProgressIndicator()),
                        );
                      },
                    ),
                  ),
                ),
                ListTile(
                  title: Text(
                    itemsModel.itemsName!,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Row(
                    children: [
                      Text(
                        "Rating ",
                        style: TextStyle(
                          color: AppColor.primarycolor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Spacer(),
                      ...List.generate(
                        4,
                        (index) => Icon(Icons.star, color: Colors.amber),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        " ${itemsModel.itemsPriceAfterDiscount}\$",
                        style: TextStyle(
                          color: AppColor.blue,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GetBuilder<FavoriteController>(
                        builder:
                            (controller) => IconButton(
                              onPressed: () {
                                if (controllerfav.isFavorites[itemsModel
                                        .itemsId] ==
                                    0) {
                                  controllerfav.setFavorite(
                                    itemsModel.itemsId!,
                                    1,
                                  );
                                  controllerfav.addFavorite(
                                    itemsModel.itemsId.toString(),
                                  );
                                } else {
                                  controllerfav.setFavorite(
                                    itemsModel.itemsId!,
                                    0,
                                  );
                                  controllerfav.removeFavorite(
                                    itemsModel.itemsId.toString(),
                                  );
                                }
                              },
                              icon: Icon(
                                controllerfav.isFavorites[itemsModel.itemsId] ==
                                        1
                                    ? Icons.favorite_outlined
                                    : Icons.favorite_border,
                                color: AppColor.secondaryColor,
                              ),
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (itemsModel.itemsDiscount != 0)
            Positioned(
              top: -3,
              left: -2,
              child: Image.asset(
                AppImageAsset.sale,
                width: 60,
                height: 60,
                fit: BoxFit.contain,
              ),
            ),
        ],
      ),
    );
  }
}
