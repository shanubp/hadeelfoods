import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hadeelfoods/controller/product_controller.dart';

import '../cart/cart_screen.dart';
import 'checkout_page.dart';
import '../../../model/product_model.dart';

class ProductSingleView extends StatefulWidget {
  final Product product;
  const ProductSingleView({super.key, required this.product});

  @override
  State<ProductSingleView> createState() => _ProductSingleViewState();
}

class _ProductSingleViewState extends State<ProductSingleView> {
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        actions: [
          Obx(() => Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartPage()),
                  );
                },
              ),
              if (controller.cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      controller.cartCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              SizedBox(width: width * 0.03),
            ],
          ),
          )
        ]),

      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 0, bottom: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 10,
                  left: 20,
                  right: 20,
                  bottom: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    //     InkWell(
                    //         onTap: () {
                    //           Navigator.pop(context);
                    //         },
                    //         child: Icon(Icons.arrow_back,color: Colors.black,)),
                    //     Icon(Icons.shopping_cart,color: Colors.black,)
                    //   ],
                    // ),
                    Center(
                      child: Image.asset(widget.product.image, height: 300),
                    ),
                    Text(
                      widget.product.name,
                      style: const TextStyle(fontSize: 16),
                    ),

                    SizedBox(height: height * 0.02),
                    Divider(color: Colors.grey.shade200),
                    SizedBox(height: height * 0.02),
                    Text('Tags:  Food,', style: TextStyle(fontSize: 14)),
                    SizedBox(height: height * 0.02),
                    Text(
                      'Collections:  Cheese,',
                      style: TextStyle(fontSize: 14),
                    ),
                    SizedBox(height: height * 0.02),
                    Text(
                      'Availability:  In Stock',
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              ExpansionTile(
                leading: const Icon(Icons.event_note, color: Colors.black),
                title: const Text(
                  "Ingredients",
                  style: TextStyle(fontSize: 14),
                ),
                children: [
                  ListTile(
                    title: const Text(
                      "Pasturized Fresh Milk",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  ListTile(
                    title: const Text(
                      "Microbal Rennet - Yogurt culture - Sterile water - table Salt",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  ListTile(
                    title: const Text(
                      "the propoltion of fat dry Article 40%,",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.star, color: Colors.black),
                title: const Text(
                  "Serving Suggestion",
                  style: TextStyle(fontSize: 14),
                ),
              ),
              ExpansionTile(
                leading: const Icon(
                  Icons.location_on_outlined,
                  color: Colors.black,
                ),
                title: const Text(
                  "Country of origin",
                  style: TextStyle(fontSize: 14),
                ),
                children: [
                  ListTile(
                    title: const Text(
                      "Made in Syria",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.storage, color: Colors.black),
                title: const Text(
                  "Storage condition",
                  style: TextStyle(fontSize: 14),
                ),
                children: [
                  ListTile(
                    title: const Text(
                      "Store at Temperature of 2 to 4 C",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
              ExpansionTile(
                leading: const Icon(Icons.question_mark, color: Colors.black),
                title: const Text(
                  "Allergen advice",
                  style: TextStyle(fontSize: 14),
                ),
                children: [
                  ListTile(
                    title: const Text("Milk", style: TextStyle(fontSize: 14)),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 10,
                  bottom: 10,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(Icons.share, color: Colors.black),
                    SizedBox(width: width * 0.02),
                    Text("Share", style: TextStyle(fontSize: 14)),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     Container(
              //       width: width * 0.4,
              //       padding: EdgeInsets.all(10),
              //       decoration: BoxDecoration(
              //         color: Colors.blue,
              //         borderRadius: BorderRadius.circular(10),
              //       ),
              //       child: Center(
              //         child: Text(
              //           'Add to Cart',
              //           style: TextStyle(
              //             color: Colors.white,
              //             fontSize: 14,
              //             fontWeight: FontWeight.bold,
              //           ),
              //         ),
              //       ),
              //     ),
              //     Container(
              //       width: width * 0.4,
              //       padding: EdgeInsets.all(10),
              //       decoration: BoxDecoration(
              //         color: Colors.red,
              //         borderRadius: BorderRadius.circular(10),
              //       ),
              //       child: Center(
              //         child: Text(
              //           'Buy now',
              //           style: TextStyle(
              //             color: Colors.white,
              //             fontSize: 14,
              //             fontWeight: FontWeight.bold,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // )
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  controller.addToCart(widget.product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Product added to cart")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text("Add to Cart", style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CheckoutPage(product: widget.product),
                    ),
                  );

                  // ScaffoldMessenger.of(context).showSnackBar(
                  //   const SnackBar(content: Text("Proceeding to checkout...")),
                  // );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text("Buy Now",
    style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
