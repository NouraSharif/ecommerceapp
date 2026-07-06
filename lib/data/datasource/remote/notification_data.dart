import 'package:ecommerceapp/core/class/crud.dart';
import 'package:ecommerceapp/linkapi.dart';

class NotificationData {
  Crud crud = Crud();

  getAllNotifications(String usersid) async {
    var response = await crud.postData(AppLink.notification, {
      "userid": usersid,
    });
    return response.fold((l) => l, (r) => r);
  }
}
