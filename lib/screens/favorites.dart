import 'package:flutter/material.dart';

class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  // List to track favorite status for each item
  List<bool> isFavoriteList = List.generate(6, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFEBA434),
        title: const Text(
          "Favorites",
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(top: 12.0, bottom: 12),
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.grey[200],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        height: MediaQuery.of(context).size.height / 1.5,
                        width: MediaQuery.of(context).size.width / 2.5,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Item Name",
                            style: TextStyle(color: Colors.black, fontSize: 18),
                          ),
                          const Text(
                            "Item Description",
                            style: TextStyle(color: Colors.grey, fontSize: 15),
                          ),
                          const Text(
                            "Item Category",
                            style: TextStyle(
                                color: Color(0xFFEBA434), fontSize: 15,fontStyle: FontStyle.italic),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Text(
                                "\$8.00",
                                style: TextStyle(
                                    color: Colors.redAccent, fontSize: 18),
                              ),
                              const SizedBox(width: 90),
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: const Color(0xFFEBA434),
                                child: GestureDetector(
                                  child: Icon(
                                    Icons.favorite,
                                    color: isFavoriteList[index]
                                        ? Colors.red
                                        : Colors.white,
                                    size: 15,
                                  ),
                                  onTap: () {
                                    setState(() {
                                      isFavoriteList[index] =
                                      !isFavoriteList[index];
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
