import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:hadeelfoods/controller/product_controller.dart';
import 'package:hadeelfoods/view/bottom_navigation/home/product_singleview.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../category/all_category.dart';
import '../../../model/product_model.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final controller = Get.put(ProductController());

  List img = [
    "assets/banner1.jpeg",
    "assets/banner2.jpeg",
    "assets/banner3.jpeg",
  ];

  final List<Map<String, dynamic>> catItem = [
    {'image': 'assets/cheeseblack.png', 'label': 'Cheese'},
    {'image': 'assets/freshcreamblack.png', 'label': 'Fresh Cream'},
    {'image': 'assets/olivesblack.png', 'label': 'Olives'},
    {'image': 'assets/picklesblack.png', 'label': 'Pickles'},
    {'image': 'assets/jamblack.png', 'label': 'Jam'},
    {'image': 'assets/halawablack.png', 'label': 'Halawa'},
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        drawer: Drawer(
          backgroundColor: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                color: Colors.red,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Menu',
                      style: TextStyle(
                        color: Colors.white,
                        // fontSize: 20,
                        // fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white,size: 16,),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),

              ListTile(
                dense: true,
                title: const Text('Home',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),
                onTap: () {
                  controller.selectedPage.value = "home";
                  Navigator.pop(context);
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: Divider(color: Colors.grey.shade200,),
              ),
              Obx(() =>
                 Column(
                   children: [
                     ListTile(
                       dense: true,
                      title: Row(


                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: const Text(
                                'Products',
                                style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                              ),
                            ),
                          ),

                          IconButton(onPressed: (){
                            controller.showProduct.value = !controller.showProduct.value;
                          },icon: Icon(controller.showProduct.value == true?Icons.minimize: Icons.add,size: 18,color: Colors.black,))
                        ],
                      ),onTap: () {
                       controller.selectedPage.value = "products"; Navigator.pop(context);
                      },

                                     ),
                     Padding(
                       padding: const EdgeInsets.only(left: 15,right: 15),
                       child: Divider(color: Colors.grey.shade200,),
                     ),
                     controller.showProduct.value == true?
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Padding(
                           padding: const EdgeInsets.only(left: 15,bottom: 10,top: 10),
                           child: Text('Our Best Categories',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),


                         ),
                         GridView.count(
                           crossAxisCount: 3,
                           crossAxisSpacing: 2,
                           // childAspectRatio: 10,
                           mainAxisSpacing: 8,
                           shrinkWrap: true,
                           physics: NeverScrollableScrollPhysics(),
                           children: List.generate(catItem.length, (index) {
                             final item = catItem[index];
                             return Column(
                               children: [
                                 Container(
                                   height: height*0.08,
                                   width: width*0.13,
                                   padding: EdgeInsets.all(10),
                                   decoration: BoxDecoration(
                                     shape: BoxShape.circle,
                                       // borderRadius: BorderRadius.circular(15),
                                       border: Border.all(color: Colors.grey)
                                   ),
                                   child: Image.asset(item["image"]!),
                                 ),

                                 Text(
                                   item["label"]!,
                                   style: TextStyle(
                                     fontSize: 12,
                                     fontWeight: FontWeight.w500,
                                   ),
                                 ),
                               ],
                             );
                           }),
                         ),
                       ],
                     ):SizedBox(),
                   ],
                 ),
              ),


              ListTile(
                dense: true,
                title: const Text('About Us',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),
                onTap: () {
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: Divider(color: Colors.grey.shade200,),
              ),
              ListTile(
                dense: true,
                title: const Text('Blog',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),
                onTap: () {
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: Divider(color: Colors.grey.shade200,),
              ),
              ListTile(
                dense: true,
                title: const Text('FAQ',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),
                onTap: () {
                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: Divider(color: Colors.grey.shade200,),
              ),
              ListTile(
                dense: true,
                title: const Text('Contacts',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),
                onTap: () {

                },
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: Divider(color: Colors.grey.shade200,),
              ),
              Obx(
                    () => Column(
                  children: [
                    ListTile(
                      dense: true,
                      title: Row(
                        children: [
                          const Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Language',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              controller.language.value = !controller.language.value;
                            },
                            icon: Icon(
                              controller.language.value == true
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down_sharp,
                              size: 18,
                              color: Colors.black,
                            ),
                          )
                        ],
                      ),
                    ),


                    controller.language.value == true
                        ? Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.selectedLanguage.value = "English";
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: controller.selectedLanguage.value ==
                                    "English"
                                    ? Colors.red.withOpacity(0.1)
                                    : Colors.grey.shade100,
                                border: Border.all(
                                  color: controller.selectedLanguage.value ==
                                      "English"
                                      ? Colors.red
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Row(
                                children: [

                                  Expanded(
                                    child: Text(
                                      "English",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        color: controller.selectedLanguage.value ==
                                            "English"
                                            ? Colors.red
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                  if (controller.selectedLanguage.value ==
                                      "English")
                                    const Icon(Icons.check_circle,
                                        color: Colors.red, size: 18),
                                ],
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              controller.selectedLanguage.value = "Arabic";
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: controller.selectedLanguage.value ==
                                    "Arabic"
                                    ? Colors.red.withOpacity(0.1)
                                    : Colors.grey.shade100,
                                border: Border.all(
                                  color: controller.selectedLanguage.value ==
                                      "Arabic"
                                      ? Colors.red
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Row(
                                children: [

                                  Expanded(
                                    child: Text(
                                      "Arabic",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        color: controller.selectedLanguage.value ==
                                            "Arabic"
                                            ? Colors.red
                                            : Colors.black87,
                                      ),
                                    ),
                                  ),
                                  if (controller.selectedLanguage.value ==
                                      "Arabic")
                                    const Icon(Icons.check_circle,
                                        color: Colors.red, size: 18),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                        : const SizedBox(),

                    ],
                  ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Divider(color: Colors.grey.shade200),
              ),

            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(
                  top: 20,
                  left: 10,
                  right: 20,
                  bottom: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      children: [
                        Builder(
                          builder: (context) => IconButton(
                            icon: Icon(Icons.menu),
                            onPressed: () {
                              Scaffold.of(context).openDrawer();
                            },
                          ),
                        ),
                        Image.asset('assets/logohadeel.png', width: width * 0.25),
                      ],
                    ),

                    Icon(Icons.phone_in_talk_outlined),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              Container(

                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.green.shade500),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width*0.8,
                      height: MediaQuery.of(context).size.height*0.05,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.blue),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Search for items...',
                          hintStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          contentPadding: EdgeInsets.only(left: 20,top: 10,bottom: 10),
                          border: InputBorder.none,
                          suffixIcon: Container(
                            decoration: BoxDecoration(
                                color: Colors.blue,
                              borderRadius: BorderRadius.only(topRight: Radius.circular(20),bottomRight: Radius.circular(20))
                            ),

                            child: Icon(Icons.search,color: Colors.white,),
                          )
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Obx(
                () {
                  if (controller.selectedPage.value == "home") {
                    return Padding(
                      padding: const EdgeInsets.only(
                        top: 10,
                        left: 20,
                        right: 20,
                        bottom: 10,
                      ),
                      child: Column(
                        children: [
                          Obx(() {
                            return Center(
                              child: Stack(
                                alignment: Alignment.bottomCenter,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: CarouselSlider.builder(
                                      itemCount: img.length,
                                      itemBuilder: (context, index, realIndex) {
                                        return Container(
                                          width: width,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                          ),
                                          child: Image.asset(
                                            img[index],
                                            fit: BoxFit.cover,
                                          ),
                                        );
                                      },
                                      options: CarouselOptions(
                                        height: height * 0.18,

                                        onPageChanged: (index, reason) {
                                          return controller.activeIndex.value =
                                              index;
                                        },
                                        autoPlay: true,
                                        enlargeCenterPage: true,
                                        viewportFraction: 1,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 20,
                                    child: AnimatedSmoothIndicator(
                                      activeIndex: controller.activeIndex.value,
                                      count: img.length,
                                      effect: SlideEffect(
                                        dotHeight: width * 0.025,
                                        dotWidth: width * 0.025,
                                        activeDotColor: Colors.blue,
                                        dotColor: Colors.grey.shade500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                          SizedBox(height: height * 0.03),

                          GridView.count(
                            crossAxisCount: 2,
                            crossAxisSpacing: 0,
                            childAspectRatio: 2.5,
                            mainAxisSpacing: 0,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            children: List.generate(catItem.length, (index) {
                              final item = catItem[index];
                              return Row(
                                children: [
                                  Container(
                                    width: width * 0.13,
                                    padding: EdgeInsets.all(5),
                                    decoration: BoxDecoration(
                                      color: Colors.cyan.shade50,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Image.asset(item["image"]!),
                                  ),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    item["label"]!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              );
                            }),
                          ),
                          SizedBox(height: height * 0.01),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AllCategoryView(),
                                ),
                              );
                            },
                            child: Container(
                              width: width * 0.25,
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  'View All',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.05),
                          Center(
                            child: Text(
                              'Popular Categories',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.01),
                          Obx(
                                () =>
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children:
                                    controller.categories.map((category) {
                                      final isSelected =
                                          controller.selectedCat.value ==
                                              category;
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6.0,
                                        ),
                                        child: InkWell(
                                          onTap: () {
                                            controller.selectedCat.value =
                                                category;
                                          },
                                          child: Container(
                                            height: height * 0.04,
                                            padding: EdgeInsets.all(9),
                                            decoration: BoxDecoration(
                                              color:
                                              isSelected
                                                  ? Colors.black
                                                  : Colors.cyan.shade50,
                                              borderRadius: BorderRadius
                                                  .circular(30),
                                            ),
                                            child: Center(
                                              child: Text(
                                                category,
                                                style: TextStyle(
                                                  color:
                                                  isSelected
                                                      ? Colors.white
                                                      : Colors.black,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                          ),

                          SizedBox(height: 10),
                          Obx(
                                () =>
                                SizedBox(
                                  height: 220,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                    controller
                                        .products[controller.selectedCat.value]!
                                        .length,
                                    itemBuilder: (context, index) {
                                      final item =
                                      controller.products[controller
                                          .selectedCat
                                          .value]![index];

                                      return ProductCard(product: item);
                                    },
                                  ),
                                ),
                          ),
                        ],
                      ),
                    );
                  } else if (controller.selectedPage.value == "products") {
                   return Obx(
                         () =>
                             SizedBox(
                               height: height * 0.9,
                               child: GridView.builder(
                                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                   crossAxisCount: 2,
                                   crossAxisSpacing: 10,
                                   mainAxisSpacing: 10,
                                   childAspectRatio: 0.8,
                                 ),
                                 itemCount: controller
                                     .products[controller.selectedCat.value]!
                                     .length,
                                 itemBuilder: (context, index) {
                                   final item = controller.products[controller.selectedCat.value]![index];
                                   return ProductCard(product: item);
                                 },
                               ),
                             )

                     //              GridView.count(
            //                crossAxisCount: 2,
            //                crossAxisSpacing: 2,
            //                mainAxisSpacing: 8,
            //                shrinkWrap: true,
            //                physics: NeverScrollableScrollPhysics(),
            //                children: List.generate(controller
            // .products[controller.selectedCat.value]!
            // .length, (index) {
            //                  final item =
            //                        controller.products[controller
            //                            .selectedCat
            //                            .value]![index];
            //                  return ProductCard(product: item);
            //                }),
            //              ),
                   );
                  }else{
                    return const Center(
                      child: Text(
                        "Page not found",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    );
                  }

                }


              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductSingleView(product: product),
                    ),
                  );
                },
                child: Container(
                  width: 145,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(product.image, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 20,
              right: 20,
              child: Obx(
                () => InkWell(
                  onTap: () {
                    product.isSelected.value = !product.isSelected.value;
                    if (product.isSelected.value) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Product Added")));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Product Removed")),
                      );
                    }
                  },
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor:
                        product.isSelected.value
                            ? Colors.red
                            : Colors.cyan.shade50,
                    child: Icon(
                      product.isSelected.value ? Icons.check : Icons.shuffle,
                      color:
                          product.isSelected.value
                              ? Colors.white
                              : Colors.black,
                      size: 15,
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 55,
              right: 20,
              child: Obx(
                () => InkWell(
                  onTap: () {
                    product.isFavourite.value = !product.isFavourite.value;
                    if (product.isFavourite.value) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("Product Added")));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Product Removed")),
                      );
                    }
                  },
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor:
                        product.isFavourite.value
                            ? Colors.red
                            : Colors.cyan.shade50,
                    child: Icon(
                      product.isFavourite.value
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color:
                          product.isFavourite.value
                              ? Colors.white
                              : Colors.black,
                      size: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(
          width: 150,
          child: Padding(
            padding: const EdgeInsets.all(6.0),
            child: Text(
              product.name,
              textAlign: TextAlign.start,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}
