import 'package:flutter/material.dart';

class SaveLocation extends StatefulWidget {
  const SaveLocation({super.key});

  @override
  State<SaveLocation> createState() => _SaveLocationState();
}

class _SaveLocationState extends State<SaveLocation> {

  final _locationController = TextEditingController();
  bool _isLocationValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFEBA434),
        title: const Text(
          "Location",
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left:5.0,top: 8),
                child: Text("Confirm your location",style: TextStyle(fontSize: 18),),
              ),
              SizedBox(height: 15,),
              TextFormField(
                controller: _locationController,
                keyboardType: TextInputType.streetAddress,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.location_on,color:Color(0xFFEBA434)),
                  hintText: 'Enter a different location',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Colors.grey), // Normal state
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: Color(0xFFEBA434), width: 2.0), // Yellow border when focused
          
                  ),
                  suffixIcon: _isLocationValid
                      ? const Icon(
                    Icons.check_circle,
                    color: Color(0xFFEBA434),
                  )
                      : null,
                ),
              ),
              SizedBox(height: 20,),
              SizedBox(
                  height: 510,
                  child: ListView.builder(
                    itemCount: 4,
                      physics: const NeverScrollableScrollPhysics(), // Disable internal scrolling
                      shrinkWrap: true,
                      itemBuilder: (context,index){
                      return Padding(
                        padding: const EdgeInsets.only(bottom:12.0),
                        child: Container(
                          height: 70,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(left:8.0,top:2),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 5.0,top: 4),
                                  child: Icon(Icons.arrow_forward_ios,size: 14,),
                                ),
                                SizedBox(width: 10,),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Location Name",style: TextStyle(fontSize: 15),),
                                    Text("Full Description of Location",style: TextStyle(fontSize: 14,color: Colors.grey),),
                                    Text("City Name",style: TextStyle(fontSize: 14,color: Colors.black54,fontStyle: FontStyle.italic),),

                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                      }),
                ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEBA434), // Yellow button
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              minimumSize: const Size(double.infinity, 50),
            ),
            onPressed: () {},
            child: const Text("Save Changes", style: TextStyle(color: Colors.white, fontSize: 16)),
          ),

          
          
            ],
          ),
        ),
      ),
    );
  }
}
