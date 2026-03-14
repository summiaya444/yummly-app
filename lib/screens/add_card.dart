import 'package:flutter/material.dart';
import 'package:yumly_new/screens/payment.dart';

import 'checkout.dart';

class AddCardScreen extends StatefulWidget {
  @override
  _AddCardScreenState createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  bool saveCard = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFFEBA434),
        title: const Text("Add Card",style: TextStyle(fontSize: 18),),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height:20),

              // Card Container
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Card Title
                    Row(
                      children: [
                        Icon(Icons.credit_card, color: Color(0xFFEBA434)),
                        SizedBox(width: 10),
                        Text(
                          'Credit/Debit Card',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 20),

                    // Cardholder Name
                    Text('Cardholder Name'),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Carrie Bradshaw',
                      ),
                    ),
                    SizedBox(height: 15),

                    // Card Number
                    Text('Card Number'),
                    TextField(
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '1267 2312 0918 2344',
                      ),
                    ),
                    SizedBox(height: 15),

                    // Expiry and CVV
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Expiration Date'),
                              TextField(
                                keyboardType: TextInputType.datetime,
                                decoration: InputDecoration(
                                  hintText: '02/2028',
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('CVV'),
                              TextField(
                                obscureText: true,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: '•••',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Save checkbox
              Row(
                children: [
                  Checkbox(
                    value: saveCard,
                    onChanged: (val) {
                      setState(() {
                        saveCard = val!;
                      });
                    },
                    activeColor: Color(0xFFEBA434),
                  ),
                  Text(
                    'Save this card for faster payments.',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),

              Spacer(),

              // Pay Now button
              Center(
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Payment()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFEBA434),
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Pay Now',
                      style: TextStyle(fontSize: 16,color: Colors.white),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
