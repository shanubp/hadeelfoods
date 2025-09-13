import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:hadeelfoods/view/bottom_navigation/home/home_screen.dart';
import 'package:hadeelfoods/view/bottom_navigation/profile/profile_screen.dart';

import '../../controller/product_controller.dart';
import 'cart/cart_screen.dart';
import 'category/all_category.dart';

class BottomNaviagtionScreen extends StatefulWidget {
  const BottomNaviagtionScreen({super.key});

  @override
  State<BottomNaviagtionScreen> createState() => _BottomNaviagtionScreenState();
}

class _BottomNaviagtionScreenState extends State<BottomNaviagtionScreen> {
  final controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    var w = MediaQuery.of(context).size.width;
    var h = MediaQuery.of(context).size.height;
    return Obx(() {
      return DefaultTabController(
        length: 4,
        child: Scaffold(
            backgroundColor: Colors.transparent,
            // extendBody: true,
            body: PageStorage(

                bucket: controller.bucket,
                child: controller.currentScreen),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.symmetric(horizontal: BorderSide(color: Colors.black))
              ),
              width: w * .85,
              height: h * .08,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    controller.index.value == 0?MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 0;
                        controller.currentScreen = MyHomePage();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.home,color: Colors.blue,size: 25,),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Home',style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 14
                          ),)
                        ],
                      ),
                    ):
                    MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 0;
                        controller.currentScreen = MyHomePage();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.home),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Home',style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: Color(0xffB4B4B4),
                              fontSize: 12
                          ),)
                        ],
                      ),
                    ),
                    controller.index.value == 1?MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 1;
                        controller.currentScreen = AllCategoryView();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.category,size: 25,color: Colors.blue,),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Category',style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 14
                          ),)
                        ],
                      ),
                    ):
                    MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 1;
                        controller.currentScreen = AllCategoryView();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.category),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Category',style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: Color(0xffB4B4B4),
                              fontSize: 12
                          ),)
                        ],
                      ),
                    ),
                    controller.index.value == 2?MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 2;
                        controller.currentScreen = ProfileScreen();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                         Icon(Icons.person,size: 25,color: Colors.blue),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Account',style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 14
                          ),)
                        ],
                      ),
                    ):
                    MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 2;
                        controller.currentScreen = ProfileScreen();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                         Icon(Icons.person),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Account',style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: Color(0xffB4B4B4),
                              fontSize: 12
                          ),)
                        ],
                      ),
                    ),
                    controller.index.value == 3?MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 3;
                        controller.currentScreen = CartPage();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_cart,size: 25,color: Colors.blue),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Cart',style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 14
                          ),)
                        ],
                      ),
                    ):
                    MaterialButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onPressed: () {
                        controller.index.value = 3;
                        controller.currentScreen = CartPage();
                      },
                      minWidth: w * 0.1,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.shopping_cart),
                          SizedBox(
                            height: h*0.01,
                          ),
                          Text('Cart',style: TextStyle(
                              fontWeight: FontWeight.w400,
                              color: Color(0xffB4B4B4),
                              fontSize: 12
                          ),)
                        ],
                      ),
                    ),

                  ],
                ),
              ),
            )
        ),
      );

    }
    );
  }
}
