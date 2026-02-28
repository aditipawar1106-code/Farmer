import 'package:flutter/material.dart';
import 'product_details_screen.dart';

class ProductListScreen extends StatelessWidget
{
  ProductListScreen({super.key});
  final List<Map<String, dynamic>> productList = [
    {
      "name": "Tomatoes",
      "price": "40/kg",
      "category": "Vegetable",
      "quantity": "100 kg",
      "description": "Fresh organic farm tomatoes",
      "farmer": "Ramesh Patil",
      "location": "Nagpur",
    },
    {
      "name": "Potatoes",
      "price": "25/kg",
      "category": "Vegetable",
      "quantity": "200 kg",
      "description": "High quality potatoes",
      "farmer": "Suresh Sharma",
      "location": "Pune",
    },
    {
      "name": "Onions",
      "price": "30/kg",
      "category": "Vegetable",
      "quantity": "150 kg",
      "description": "Red onions from farm",
      "farmer": "Amit Verma",
      "location": "Nashik",
    }
  ];

  static const Color primaryGreen = Color(0xFF1B5E20);
  Widget headerCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 15),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
        ),
      ),
      child: const Text("Products",
        style: TextStyle(color: Colors.white,
          fontSize: 24, fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget productCard(BuildContext context, Map<String, dynamic> product)
  {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text(product['name'],
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text("₹ ${product['price']}"),
            ],
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
            onPressed: ()
            {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsScreen(product: product),
                ),
              );
            },
            child: const Text("View Details"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          headerCard(context),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: productList.length,
              itemBuilder: (context, index) {
                return productCard(context, productList[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}