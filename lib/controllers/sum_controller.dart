import 'package:get/get.dart';

class SimpleSumController extends GetxController {
  int sum = 0;

  void calculateSum(int a, int b) {
    sum = a + b;
    update(); // Notifies GetBuilder to rebuild
  }
}

class ReactiveSumController extends GetxController {
  var sum = 0.obs;

  void calculateSum(int a, int b) {
    sum.value = a + b;
  }
}
