import 'package:flutter/material.dart';
import 'package:yumly_new/screens/forget_pw.dart';
import 'package:yumly_new/screens/sign_up.dart';
import 'package:yumly_new/screens/signupp.dart';

import 'login.dart';

class StartPg extends StatefulWidget {
  const StartPg({super.key});

  @override
  State<StartPg> createState() => _StartPgState();
}

class _StartPgState extends State<StartPg> {

  final PageController _pageController=PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(child: PageView(
            controller: _pageController,
            children: [
              _buildPage("A Feast Awaits", "All your favorite meals so fine, \n   Order with ease, at any time",
              "assets/images/start-1.png", "Continue",true,false),
              _buildPage("Just One Click", "    Get delivery at your doorstep,\n Your meal arrives, fresh and quick", "assets/images/start-2.png",
                  "Get Started",false,true)
            ],
          ))
        ],
      )


      );
  }
  Widget _buildPage(String title,String subtitle, String imagepath, String buttonText, bool _ispage,bool showButton){
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(child:
        Container(height: MediaQuery.of(context).size.height*0.52,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Color(0xFFEBA434),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(140)),
          ),
          child: Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top:50,
                  left: 0,right: 0,
                  child: Center(child: Container(
                    height:180 ,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage("assets/images/yumly-logo.png"))),
                  ),),
                ),
                Positioned(
                  bottom: -120, // Shift it upwards to overlap both sections
                  left: MediaQuery.of(context).size.width *0.14, // Adjust position
                  child:SizedBox(
                    height: 300,
                    width:300,
              child: Container(
                      child: Image.asset(
                        imagepath,
                        fit: BoxFit.cover
                        ,
                      ),
                    ),
                  ),
                ),             ],
            ),
          ),
        )),

        Padding(
          padding: EdgeInsets.only(top:showButton? 530: 580.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(title,style: TextStyle(fontSize: 23),),
                Text(subtitle,style: TextStyle(fontSize: 16,color: Colors.black87),),
                SizedBox(height:showButton? 40: 60 ,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDots(isActive: _ispage),
                    SizedBox(width: 7,),
                    _buildDots(isActive: !_ispage)
                  ],
                ),
                SizedBox(height:showButton? 30:15,),
                if (showButton)

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Login(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFEBA434),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 12),
                    ),
                    child: const Text(
                      "Get Started",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),

              ],
            ),
          ),
        ),

      ],
    );

}

  Widget _buildDots({required bool isActive}){
    return Container(
      height: 10,
      width: 10,
      decoration: BoxDecoration(shape: BoxShape.circle,
        color: isActive? Color(0xFFEBA434): Colors.grey,),
    );
  }
}
