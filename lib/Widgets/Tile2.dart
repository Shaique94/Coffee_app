import 'package:flutter/material.dart';

class Tile2 extends StatelessWidget {
  Tile2({super.key});

  final List<String> coffeeList = [
    "Cappuccino",
    "Espresso",
    "Latte",
    "Flat Coffee",
    "Americano",
  ];
  final List<String> coffeeListDescription = [
    "Take a Sip of amazing\ncoffee",
    "Espresso a Sip of amazing\ncoffee",
    "Latte a Sip of amazing\ncoffee",
    "Flat Coffee a Sip of amazing\ncoffee",
    "Americano a Sip of amazing\ncoffee",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.vertical,
        itemCount: coffeeList.length,
        itemBuilder: (context, index) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: 10),
              height: 250,
              width: 160,
              decoration: BoxDecoration(
                color: Colors.grey.shade700.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Stack(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 160,
                              width: 140,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage("assets/coffee.jpg"),
                                  fit: BoxFit.cover,
                                ),
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "5 Coffee Beans You\nMust Try",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    coffeeListDescription[index],
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),

                                  SizedBox(height: 12),

                                  // Add button BELOW description
                                  Row(
                                    children: [
                                      Container(
                                        height: 30,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.orange,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: const [
                                            Icon(
                                              Icons.visibility,
                                              color: Colors.white,
                                              size: 16,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              "View",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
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
    );
  }
}
