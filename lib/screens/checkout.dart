import 'package:flutter/material.dart';
import 'package:yumly_new/screens/profile.dart';
import 'package:yumly_new/screens/sign_up.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  late int num =0;
  late int total;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color(0xFFEBA434),
        iconTheme: IconThemeData(color: Colors.black),
        title: const Text('My Cart',style: TextStyle(
            color: Colors.black,
          fontSize: 18
        ),),
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert_rounded, color: Colors.black, size: 30),
            onSelected: (value) {
              if (value == "empty_cart") {
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: "empty_cart",
                child: Text("Empty Cart", style: TextStyle(fontSize:15),),
              ),
            ],
          )
        ],
        centerTitle: true,
      ),

      body: Stack(
        children: [
          Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top:15.0,left :25),
              child: Text('Order Summary',style: TextStyle(color:Colors.black,fontSize: 20,
                  fontWeight: FontWeight.bold),),
            ),
            Flexible(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: ListView.builder(
                  shrinkWrap: true, // Add this line to prevent extra space
                  itemCount: 6,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Container(
                            height: 130,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 18),
                              child: Row(
                                children: [
                                  Container(
                                    height: 100,
                                    width: 140,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      // image: DecorationImage(
                                      //   image: AssetImage(''),
                                      //   fit: BoxFit.fitHeight,
                                      ),
                                    ),

                                  SizedBox(width: 5),
                                  Expanded(  // ✅ Wrap this Column inside Expanded
                                    child: Padding(
                                      padding: EdgeInsets.only(top: 5, right: 5),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Double Burger',
                                                style: TextStyle(
                                                  fontSize: 19,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              IconButton(
                                                onPressed: () {},
                                                icon: Icon(
                                                  Icons.delete,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            'Double Beef',
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: Colors.black38,
                                            ),
                                          ),
                                          SizedBox(height:4),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '\$40.00',
                                                style: TextStyle(
                                                  fontSize: 19,
                                                  color: Colors.red,
                                                ),
                                              ),
                                              Spacer(),  // ✅ Adds space between the price and quantity selector
                                              Container(
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  border: Border.all(
                                                    color: Colors.black,
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    IconButton(
                                                      icon: const Icon(Icons.remove),
                                                      onPressed: () {
                                                        setState(() {
                                                          if (num > 0) num--;
                                                        });
                                                      },
                                                    ),
                                                    Text(num.toString(),style: TextStyle(fontSize: 18),),
                                                    IconButton(
                                                      icon: const Icon(Icons.add),
                                                      onPressed: () {
                                                        setState(() {
                                                          num++;
                                                        });
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                            ),
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                          thickness: 2,
                          indent: 20,
                          endIndent: 20,
                        ),
                      ],
                    );

                  },
                ),
              ),
            ),
            Positioned(
              left:10,right:10,top:230,
              child: Container(
                height:270,
                width: double.infinity,
                decoration: BoxDecoration(
                    border: Border.all(style: BorderStyle.solid)
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top:15,left: 20,right: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start
                    ,children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                              height: 50,
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Enter Voucher code',
                                  hintStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(
                                      borderSide: BorderSide(color:Color(0xFFEBA434),width: 2 )
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                                onChanged: (value) {
                                  // Handle the search logic here
                                  print('Search query: $value');
                                },
                              ),
                            ),
                          ),

                        SizedBox(width: 10,),
                        Padding(
                          padding: const EdgeInsets.only(right: 2.0),
                          child: Expanded(
                            flex: 1,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFEBA434),
                                borderRadius: BorderRadius.circular(8)
                              ),
                              width: 100,
                              height: 50,
                              child: ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent
                              ), child: Text('Apply',style: TextStyle(color: Colors.white,fontSize: 17),),),

                            ),
                          ),
                        )
                      ],
                    )
                    ,
                    SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0,right:12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Sub Total',style: TextStyle(color: Colors.black,fontSize: 17),),
                          Text('\$40.07',style: TextStyle(color: Colors.black,fontSize: 17),),],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0,right:12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Shipping',style: TextStyle(color: Colors.black,fontSize: 17),),
                          Text('\$10.79',style: TextStyle(color: Colors.black,fontSize: 17),),],
                      ),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(left: 5.0,right:12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("GST's",style: TextStyle(color: Colors.black,fontSize: 17),),
                            Text('\$7.79',style: TextStyle(color: Colors.black,fontSize: 17),),],
                        ),),
                    SizedBox(height:4),
                    Divider(
                      color: Colors.black,
                      thickness:2,
                      indent: 5,
                      endIndent: 12,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0,right:12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total',style: TextStyle(color: Colors.black,fontSize: 18),),
                          Text('\$57.86',style: TextStyle(color: Colors.black,fontSize: 18),),],
                      ),
                    ),
                    SizedBox(height: 10,),
                    SizedBox(
                      height: 45,
                      width: double.infinity,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xFFEBA434),
                        ),
                        child: ElevatedButton(onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Profile()));
                        }, child:
                         Text('Place Order',style: TextStyle(color: Colors.white,fontSize: 17),)
                          ,style: ElevatedButton.styleFrom(shadowColor: Colors.transparent,backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),),
                      ),


                    ),),),


                  ],
                  ),
                ),
              ),)

          ],
        ),
        ], ),
    );
  }
}
