import 'package:coffee_app/Widgets/Tile.dart';
import 'package:coffee_app/Widgets/Tile2.dart';
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final List<String> coffeeList = [
    "Cappuccino",
    "Espresso",
    "Latte",
    "Flat Coffee",
    "Americano",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(items: [
          BottomNavigationBarItem(icon: Icon(Icons.home , color: Colors.orange,),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_basket),label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),

        ]),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade800.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.apps,
                          size: 30,
                          color: Colors.grey.withValues(alpha: 0.7),
                        ),
                      ),
                      Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade800.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset('assets/profileicon.png'),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    "Find the best\ncoffee for you",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 30,
                    ),
                  ),
                ),
                Container(
                  width: double.maxFinite,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey.shade800.withValues(alpha: 0.8),
                  ),
                  child: Row(
                    //icon
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.search),
                      ),
                      Expanded(
                        child: TextFormField(
                          decoration: InputDecoration(
                            hintText: "Find your coffee",
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500.withValues(
                                alpha: 0.7,
                              ),
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),
                Container(
                  height: 30,
                  width: double.maxFinite,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.only(right: 10),
                        height: 30,
                        width: 90,
                        child: Center(
                          child: Text(
                            coffeeList[index],
                            style: TextStyle(
                              color: index == 0
                                  ? Colors.orange
                                  : Colors.grey.shade700.withValues(alpha: 0.9),
                              fontSize: 16,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 30),
                Tile(),
                SizedBox(height: 30),
                Text("Special For You", style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                )
                ),
                SizedBox(height: 10),
                Tile2(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
