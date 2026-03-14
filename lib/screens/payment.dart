import 'package:flutter/material.dart';
import 'package:yumly_new/screens/add_card.dart';
import 'package:yumly_new/screens/add_cart.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {

  final cash = Icons.money_sharp;
  final bank = Icons.account_balance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFEBA434),
        title: const Text(
          "Payment Method",
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            others(cash, "Cash on Delivery"),
            const SizedBox(height: 12),
            Container(
              height: 350,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Credit/Debit Card", style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 15),
                    cardDetails("Axis Bank", " * * * * 9 8 7 6", "assets/images/mastercard.png"),
                    cardDetails("ABC Bank", " * * * * 8 8 8 6", "assets/images/visa.png"),
                    cardDetails("PayPal Account", " * * * * 8 8 8 6", "assets/images/paypal.png"),

                     GestureDetector(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>AddCardScreen()));
                      },child:Container(
                      height: 60,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(15.0),
                          child: Row(
                            children: [
                              Icon(Icons.add, color: const Color(0xFFEBA434), size: 30),
                              const SizedBox(width: 10),
                              Text("Add Card", style: const TextStyle(fontSize: 17)),
                              const Spacer(),
                              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                            ],
                          ),
                        ),
                      ),
                    )

                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),
            others(
              bank, "Net Banking",
            ),
            const Spacer(),
            const CheckoutButton(),
          ],
        ),
      ),
    );
  }

  Widget paymentOption({required IconData icon, required String title}) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white60,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFEBA434), size: 30),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(fontSize: 17)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget cardDetails(String name, String number, String logo) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              SizedBox(
                height: 35,
                width: 50,
                child: Image.asset(logo, height: 30, width: 30),
              ),
              const SizedBox(width: 15),
              Text(name, style: const TextStyle(fontSize: 17)),

              // Set overflow and maxLines for the 'number' Text widget
              Expanded(
                child: Text(
                  number,
                  style: const TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const Spacer(),
              const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

Widget others(IconData icon,String name){
  return Padding(
    padding: const EdgeInsets.all(5.0),
    child: Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFEBA434), size: 30),
            const SizedBox(width: 10),
            Text(name, style: const TextStyle(fontSize: 17)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    ),
  );

}

class CheckoutButton extends StatelessWidget {
  const CheckoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFEBA434), // Yellow button
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {},
      child: const Text("Check out", style: TextStyle(color: Colors.white, fontSize: 16)),
    );
  }
}
