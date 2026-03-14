import 'package:flutter/material.dart';
import 'package:yumly_new/screens/checkout.dart';

class ForgetPw extends StatefulWidget {
  const ForgetPw({super.key});

  @override
  State<ForgetPw> createState() => _ForgetPwState();
}

class _ForgetPwState extends State<ForgetPw> {

  String _selectedOption = "Email";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   leading: IconButton(onPressed: (){Navigator.pop(context);},
      //       icon: Icon(Icons.arrow_back_outlined,color: Color(0xFFEBA434),size: 25,)),
      // ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(padding: EdgeInsets.only(top:50,left:10,right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(onPressed: (){Navigator.pop(context);},
                    icon:  Icon(Icons.arrow_back_outlined,color: Colors.black,size: 25,)),
                Padding(
                  padding: const EdgeInsets.only(top:10.0,left: 15),
                  child: Text("Forget Password",style: TextStyle(fontSize: 22,color: Colors.black),),
                ),
                Padding(padding: EdgeInsets.only(left: 15,top: 5),
                  child:Text("Select which contact detail should we use to reset your password",
                  style: TextStyle(color: Colors.black54,fontSize: 16,) )),
                Padding(padding: EdgeInsets.only(left: 15,top: 30),child:
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedOption = "Email";
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: _selectedOption == "Email"
                                    ? Color(0xFFEBA434)
                                    : Colors.black26),
                            color: _selectedOption == "Email"
                                ? Colors.green.withOpacity(0.1)
                                : Colors.white,
                          ),
                          child: ListTile(
                            leading: Icon(Icons.email, color: Color(0xFFEBA434)),
                            title: Text("Email"),
                            subtitle: Text("Send to your email"),
                            trailing: _selectedOption == "Email"
                                ? Icon(Icons.check_circle, color:Color(0xFFEBA434))
                                : null,
                          ),
                        ),
                      ),
                      SizedBox(height: 15,),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedOption = "Phone Number";
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: _selectedOption == "Phone Number"
                                    ? Color(0xFFEBA434)
                                    : Colors.black26),
                            color: _selectedOption == "Phone Number"
                                ? Colors.green.withOpacity(0.1)
                                : Colors.white,
                          ),
                          child: ListTile(
                            leading: Icon(Icons.call, color: Color(0xFFEBA434)),
                            title: Text("Phone Number"),
                            subtitle: Text("Send to your phone number"),
                            trailing: _selectedOption == "Phone Number"
                                ? Icon(Icons.check_circle, color:Color(0xFFEBA434))
                                : null,
                          ),
                        ),
                      ),
                      SizedBox(height: 25,),
    Container(
    height:48,
    width: double.infinity,
    child: ElevatedButton(onPressed: ()
    {Navigator.push(context, MaterialPageRoute(builder: (context)=>Cart()));},
    child: Text("Continue ",style: TextStyle(fontSize: 19,color: Colors.white)),
    style: ButtonStyle(
    backgroundColor: MaterialStateProperty.resolveWith((states){
    if (states.contains(MaterialState.pressed)){
    return Colors.white12;
    }
    return Color(0xFFEBA434);
    })
    ,padding : MaterialStateProperty.all( EdgeInsets.symmetric(horizontal: 20, vertical: 12),),
    shape: MaterialStateProperty.all(
    RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(3)),),
    ),
    ),
    ),
                    ],
                  ),)
              ],
            ),),

        ],

      ),
    );
  }
}
