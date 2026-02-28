import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatefulWidget
{
  final Map<String, dynamic> product;
  ProductDetailsScreen({super.key, required this.product});
  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen>
{
  final _formKey = GlobalKey<FormState>();
  late TextEditingController name;
  late TextEditingController price;
  late TextEditingController category;
  late TextEditingController quantity;
  late TextEditingController description;
  late TextEditingController harvestedDate;
  @override
  void initState()
  {
    super.initState();
    name = TextEditingController(text: widget.product['name']);
    price = TextEditingController(text: widget.product['price']);
    category = TextEditingController(text: widget.product['category']);
    quantity = TextEditingController(text: widget.product['quantity']);
    description = TextEditingController(text: widget.product['description']);
    harvestedDate =
        TextEditingController(text: widget.product['harvestedDate']);
  }

  Widget header()
  {
    return Container(
      width: double.infinity,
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
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back,
                  color: Colors.white, size: 28),
            ),
          ),
          const Text("Product Details",
            style: TextStyle(color: Colors.white,
              fontSize: 22, fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration box(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    );
  }

  /// SUCCESS POPUP
  void showSuccess() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 10),
            Text("Details Updated Successfully"),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          header(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [

                    /// PRODUCT NAME
                    TextFormField(
                      controller: name,
                      decoration: box("Product Name"),
                      validator: (v) =>
                      v == null || v.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),

                    /// PRICE
                    TextFormField(
                      controller: price,
                      keyboardType: TextInputType.number,
                      decoration: box("Price"),
                      validator: (v) {
                        if (v == null || v.isEmpty) return "Required";
                        if (double.tryParse(v) == null) {
                          return "Enter valid price";
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),

                    /// CATEGORY
                    TextFormField(
                      controller: category,
                      decoration: box("Category"),
                      validator: (v) =>
                      v == null || v.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),

                    /// QUANTITY
                    TextFormField(
                      controller: quantity,
                      keyboardType: TextInputType.number,
                      decoration: box("Quantity"),
                      validator: (v) =>
                      v == null || v.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),

                    /// DESCRIPTION
                    TextFormField(
                      controller: description,
                      maxLines: 3,
                      decoration: box("Description"),
                      validator: (v) =>
                      v == null || v.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 12),

                    /// HARVESTED DATE (FIXED - SINGLE FIELD)
                    TextFormField(
                      controller: harvestedDate,
                      decoration: box("Harvested Date"),
                      validator: (v) =>
                      v == null || v.isEmpty ? "Required" : null,
                    ),

                    const SizedBox(height: 15),

                    /// STATUS
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Verification Status: ${widget.product['status']}",
                        style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    /// PRODUCT IMAGES
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Product Images",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// PLACEHOLDER IMAGE (NO URL ERROR)
                    SizedBox(
                      height: 100,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                            ),
                            child: const Icon(Icons.image,
                                size: 40, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    /// ADD IMAGE BUTTON (DIRECTLY BELOW)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add),
                        label: const Text("Add Image"),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// UPDATE BUTTON (ORANGE GRADIENT + VALIDATION)
                    Container(
                      width: double.infinity,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF57C00), Color(0xFFFFB74D)],
                        ),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            showSuccess();
                          }
                        },
                        child: const Text(
                          "Update Product",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}