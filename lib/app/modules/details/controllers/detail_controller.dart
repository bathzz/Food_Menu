import 'package:get/get.dart';

class DetailController extends GetxController {
  var quantity = 1.obs;

  void increment() => quantity.value++;
  void decrement() {
    if (quantity.value > 1) quantity.value--;
  }
}
