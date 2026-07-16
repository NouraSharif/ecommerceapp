import 'package:ecommerceapp/core/class/crud.dart';
import 'package:ecommerceapp/linkapi.dart';

class OrdersDetailsData {
  Crud crud = Crud();

  ordersDetails(String ordersId) async {
    var response = await crud.postData(AppLink.ordersdetails, {
      "ordersid": ordersId,
    });
    return response.fold((l) => l, (r) => r);
  }
}
