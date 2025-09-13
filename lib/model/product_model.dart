import 'package:get/get.dart';

class Product {
  final String name;
  final String image;
  var isSelected = false.obs;
  var isFavourite = false.obs;

  Product({required this.name, required this.image});
}