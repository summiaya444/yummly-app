import 'package:flutter/material.dart';
import 'package:yumly_new/screens/checkout.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
    child:
        Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xFFEBA434),
            title: const Text("All Categories",style: TextStyle(fontSize: 18),),
            actions: [
              IconButton(
                icon: const Icon(Icons.shopping_cart,color: Colors.black,),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart()));
                },
              ),
            ],
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Chips
                  Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: SizedBox(

                          height: 45,
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide.none,
                              ),
                              hintText: 'Search your favorite food...',
                              hintStyle: TextStyle(color: Colors.white),
                              prefixIcon: const Icon(Icons.search_sharp,color: Colors.white),
                              filled: true,
                              fillColor:Color(0xFFEBA434),

                            ),

                          ),
                        ),
                      ),
                      SizedBox(width: 7,),
                      Expanded(
                        flex: 1,
                        child: SizedBox(
                          height: 45,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFEBA434),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.sort,color: Colors.white,),

                          ),
                        ),
                      ),

                    ],
                  ),
          SizedBox(height: 20,),
          SizedBox(
            height: 40,

                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryChip("Burgers"),
                      _buildCategoryChip("Pastas"),
                      _buildCategoryChip("Sushi"),
                      _buildCategoryChip("Dessert"),
                      _buildCategoryChip("Drinks"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Food Items Grid
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.8, // Larger containers
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.grey[300],
                        ),
                        child: LayoutBuilder(
                            builder: (context, constraints) {
                              return Padding(
                                padding: const EdgeInsets.only(left:10.0,right:10,top:10,bottom:5),
                                child: Stack(
                                  children: [
                                    Container(
                                      height:constraints.maxHeight/1.8,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white54,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    Positioned(
                                        top: constraints.maxHeight/1.7,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Item Name",style: TextStyle(color: Colors.black,fontSize: 15),),
                                            Text("Item Description",style: TextStyle(color: Colors.grey,fontSize: 13),),
                                            Row(
                                              children: [
                                                Text("\$8.00",style: TextStyle(color: Colors.redAccent,fontSize: 16),),
                                                SizedBox(width: 75,),
                                                CircleAvatar(
                                                  radius: 15,
                                                  backgroundColor: Color(0xFFEBA434),
                                                  child: Icon( Icons.add,color: Colors.black,),
                                                ),
                                              ],
                                            ),

                                          ],
                                        ))


                                  ],
                                ),
                              );}),

                        // child: Align(
                        //   alignment: Alignment.topRight,
                        //   child: Container(
                        //     padding: const EdgeInsets.all(8),
                        //     margin: const EdgeInsets.all(12),
                        //     decoration: BoxDecoration(
                        //       color: const Color(0xFFEBA434),
                        //       borderRadius: BorderRadius.circular(12),
                        //     ),
                        //     child: const Text(
                        //       "15% off",
                        //       style: TextStyle(color: Colors.white),
                        //     ),
                        //   ),
                        // ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),);
    }

  Widget _buildCategoryChip(String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(label),
    backgroundColor: Color(0xFFEBA434),
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(10), // Rounded edges
    side: BorderSide(color: Colors.white),
    ),
    ),);
  }
}


