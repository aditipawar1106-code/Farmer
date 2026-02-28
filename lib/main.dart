import 'package:flutter/material.dart';
import 'screens/product_details_screen.dart';

void main()
{
  runApp(const MyApp());
}

class MyApp extends StatelessWidget
{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductListScreen(),
    );
  }
}

class ProductListScreen extends StatelessWidget
{
  ProductListScreen({super.key});
  final List<Map<String, dynamic>> products = [
    {
      "name": "Tomatoes",
      "price": "40",
      "category": "Vegetable",
      "quantity": "100",
      "description": "Fresh organic tomatoes",
      "harvestedDate": "10 Feb 2026",
      "status": "Pending",
      "images": ["https://via.placeholder.com/150"]
    }
  ];
  Widget header(BuildContext context)
  {
    return Container(width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 15),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
        ),
      ),
      child: Stack(alignment: Alignment.center,
        children: [Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () {},
              child: const Icon(Icons.arrow_back,
                  color: Colors.white, size: 28),
            ),
          ),
          const Text("Products", style: TextStyle(
              color: Colors.white, fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(BuildContext context, Map<String, dynamic> product)
  {
    return GestureDetector(onTap: () {
        Navigator.push(context,
          MaterialPageRoute(builder: (_) => ProductDetailsScreen(
              product: Map<String, dynamic>.from(product),
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          border: Border.all(color: Colors.orange),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(children: [
            const Icon(Icons.eco, color: Colors.orange, size: 30),
            const SizedBox(width: 12),
            Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(product['name'],
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text("₹${product['price']}",
                    style: const TextStyle(
                        fontSize: 16, color: Colors.black,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(body: Column(
        children: [header(context),
          Expanded(child: ListView.builder(
              itemCount: products.length,
              itemBuilder: (_, index) {
                return statCard(context, products[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}