import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../model/product_model.dart';
import '../view/bottom_navigation/home/home_screen.dart';

class ProductController extends GetxController{
  var activeIndex = 0.obs;


  var categories = ['Cheese','Fresh Cream','Olives','Pickles'].obs;

  RxString selectedCat = 'Cheese'.obs;

  var products = <String, List<Product>> {
    'Cheese':[
      Product (name: 'SHELAL CHEESE DAILY',image:'assets/SHELALCHEESEDAILY10KG.webp'),
      Product (name: 'EGYPTIAN DOUBLE CREAM CHEESE DAILY',image:'assets/EGYPTIANDOUBLECREAMCHEESEDAILY09KG.webp'),
      Product(name: 'EGYPTIAN ISTANBOLI CHEESE DAILY', image: 'assets/EGYPTIANISTANBOLICHEESEDAILY09KG.webp'),
      Product(name: 'EGYPTIAN ROOMY CHEESE DAILY', image: 'assets/EGYPTIANROOMYCHEESEDAILY.webp'),
    ],
    'Fresh Cream':[
      Product(name: 'SPICY LABNEH SALAD DAILY', image: 'assets/SPICY_LABNEH_SALAD_DAILY_05_KG.webp'),
      Product (name: 'FRESH CREAM (QISTA) DAILY',image:'assets/FRESH_CREAM_QISTA_DAILY_05_KG.webp'),
      Product (name: 'TURKISH LABNEH DAILY',image:'assets/Turkish_Labneh_Daily_Saudi_Arabia.webp'),
    ],
    'Olives':[
      Product (name: 'SPANISH PITTED GREEN OLIVES DAILY',image:'assets/SPANISH_PITTED_GREEN_OLIVES_DAILY_6_1200_GM.webp'),
      Product (name: 'EGYPTIAN GREEN OLIVES DAILY',image:'assets/EGYPTIAN_GREEN_OLIVES_DAILY_10_KG.webp'),

    ],
    'Pickles':[
      Product (name: 'MANGO SLICED PICKLE IN OIL DAILY',image:'assets/MANGO_SLICED_PICKLE_IN_OIL_DAILY_20_KG.webp'),
      Product (name: 'SYRIAN MIXED PICKLES DAILY',image:'assets/SYRIAN_MIXED_PICKLES_DAILY_08_KG.webp'),

    ],

  }.obs;


  RxBool isFavourite = false.obs;

  RxBool isSelected = false.obs;

  // var cartCount = 0.obs;

  int get cartCount => cartItems.length;


  RxBool showProduct = false.obs;

   RxBool language = false.obs;
   RxString selectedLanguage = 'English'.obs;

  var selectedPage = "home".obs;

  var cartItems = <Product>[].obs;

  // void addToCart() {
  //   cartCount++;
  // }

  void addToCart(Product product) {
    cartItems.add(product);
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
  }

  PageStorageBucket bucket = PageStorageBucket();
  RxInt index = 0.obs;
  Widget currentScreen = MyHomePage();


}