
import 'package:get/get.dart';
 import 'package:societybook/controller/notice_controller.dart';
 import 'package:societybook/controller/user_controller.dart';

class DependencyInjection {
  static void init() {
    Get.put(NoticeController());
    //Get.put(CompliantController());
    Get.put(UserController());
  }
}
