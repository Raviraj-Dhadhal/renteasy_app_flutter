import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart'; //GetxController
import 'package:get_storage/get_storage.dart';
import 'package:renteasy_app/features/authentication/screens/login/login.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get instance => Get.find();

  // variables
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs; // obs is observer widget that will change design without stateful widget,
  // you can use final instead of Rx<int> but Rx<int> is getx method to define variable that can change and state can change on the design
                                  
  // Update Current index when page scroll
  void updatePageIndicator(index) => currentPageIndex.value = index; // instead of {return } directly use =>

  // Jump to the specefic dot selected page
  void dotNavigationClick(index){
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

  // Update current index & jump to next page
  void nextPage(){
    if (currentPageIndex.value == 2){
      final storage = GetStorage();
      if (kDebugMode) {
        print('================ GET STORAGE Next Button ================');
        print(storage.read('isFirstTime'));
      }
      storage.write('isFirstTime', false);
      if (kDebugMode) {
        print('================ GET STORAGE Next Button ================');
        print(storage.read('isFirstTime'));
      }
      Get.offAll(() => const LoginScreen());
    }
    else{
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

  // Update current index & jump to last page
  void skipPage(){
    final storage = GetStorage();
    storage.write('isFirstTime', false);
    Get.offAll(() => const LoginScreen());
  }

}