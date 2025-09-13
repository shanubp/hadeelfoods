import 'package:flutter/material.dart';

class AllCategoryView extends StatefulWidget {
  const AllCategoryView({super.key});

  @override
  State<AllCategoryView> createState() => _AllCategoryViewState();
}

class _AllCategoryViewState extends State<AllCategoryView> {

  final List<Map<String, dynamic>> catItem = [
    {'image': 'assets/cheeseblack.png', 'label': 'Cheese'},
    {'image': 'assets/freshcreamblack.png', 'label': 'Fresh Cream'},
    {'image': 'assets/halawablack.png', 'label': 'Halawa'},
    {'image': 'assets/jamblack.png', 'label': 'Jam'},
    {'image': 'assets/mortadellablack.webp', 'label': 'Mortadella'},
    {'image': 'assets/olivesblack.png', 'label': 'Olives'},
    {'image': 'assets/picklesblack.png', 'label': 'Pickles'},


  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
        child: Column(
          children: [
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
                      height: height*0.086,
                      // width: width*0.13,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                          border: Border(right: BorderSide(color: Colors.grey,),left: BorderSide(color: Colors.grey,),
                          top: BorderSide(color: Colors.grey,)

                          )
                      ),
                      child: Image.asset(item["image"]!),
                    ),
                    SizedBox(height: height*0.01,),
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

          ],
        ),
      ),
    );
  }
}
