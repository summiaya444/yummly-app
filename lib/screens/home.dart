import 'package:flutter/material.dart';
import 'package:yumly_new/screens/add_cart.dart';
import 'package:yumly_new/screens/categories.dart';
import 'package:yumly_new/screens/location-save.dart';
import 'package:yumly_new/screens/profile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> categories = ['Pizza',
    'Burgers',
    'Pasta',
    'Sushi',
    'Desserts',
    'Drinks',];


  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Color(0xFFEBA434),
          leading: IconButton(icon: Icon(Icons.settings,),
            onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context)=>Profile()));
            },),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 15),
              child: SizedBox(
                height: 35,
                child: CircleAvatar(
                  backgroundColor: Colors.black,
                  child: Icon(Icons.person,color: Colors.white),
                ),
              ),
            ),
          ],
          elevation: 0,
          title: GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>SaveLocation()));
            },
            child: Container(

              padding: EdgeInsets.symmetric(horizontal: 4,vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white54,
                borderRadius: BorderRadius.circular(10)
              ),
              child: Row(
                children: [
                  Icon(Icons.location_on, color: Colors.black),
                  SizedBox(width: 7),
                  SizedBox(
                    width: 200, // Adjust the width to allow more space for text
                    child: Text(
                      "B4 Sunshine Society, FB Area",
                      overflow: TextOverflow.ellipsis, // Add ellipsis when text overflows
                      maxLines: 1,
                      style: TextStyle(fontSize: 16), // Optional: Set text style
                    ),
                  ),
                ],
              ),
            ),
          ),
              ),
        body: Padding(
          padding: const EdgeInsets.only(left: 15.0,top:15,bottom:5,right:8),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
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
          const SizedBox(height: 20),

          // Promo Banner
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      return Container(
                        height: 170,
                        width: 300, // Set a smaller width for each item
                        margin: const EdgeInsets.only(right: 10), // Add spacing between items
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.orangeAccent[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 20),

                // Categories
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    InkWell(onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Categories()));},
                      child: Text("View All", style: TextStyle(color:  Color(0xFFEBA434)))),
                      ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                      height: 120,
                      child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                      return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: Column(
                      children: [
                      CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey[300],),
                      const SizedBox(height: 8),
                      Text(categories[index],),
                      ],
                      ),
                      );
                      }

                  ),
                ),
                const SizedBox(height: 20),

                // Popular Today
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Popular Today", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 16),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0, right: 5),
                      child: SizedBox(
                        height: 900, // Increase height as needed
                        child: GridView.builder(
                          shrinkWrap: true, // Ensures GridView only takes required height
                          physics: NeverScrollableScrollPhysics(), // Prevents internal scrolling
                          itemCount: 10,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, // Two columns
                            crossAxisSpacing: 10, // Space between columns
                            mainAxisSpacing: 10, // Space between rows
                            childAspectRatio: 0.8, // Controls item size
                          ),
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
                                              GestureDetector(
                                                onTap: (){
                                                  Navigator.push(context, MaterialPageRoute(builder: (context)=>AddCart()));
                                                },
                                                child: CircleAvatar(
                                                  radius: 15,
                                                  backgroundColor: Color(0xFFEBA434),
                                                  child: Icon( Icons.add,color: Colors.black,),
                                                  ),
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
                    ),
    ],
                ),
              ],
            ),

          ),
        )
        ),
    );


  }
}
