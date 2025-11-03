import 'package:flutter/material.dart';

void main() {
  runApp(DiscountApp());
}

class DiscountApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Discount Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DiscountPage(),
    );
  }
}

class DiscountPage extends StatefulWidget {
  @override
  _DiscountPageState createState() => _DiscountPageState();
}

class _DiscountPageState extends State<DiscountPage> {
  final TextEditingController priceController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  double? finalPrice;

  void calculateDiscount() {
    double price = double.tryParse(priceController.text) ?? 0;
    double discount = double.tryParse(discountController.text) ?? 0;

    if (discount < 0 || discount > 100) {
      setState(() {
        finalPrice = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Discount must be between 0 and 100")),
      );
      return;
    }

    double discountAmount = price * (discount / 100);
    double result = price - discountAmount;

    setState(() {
      finalPrice = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Discount Calculator",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: Colors.cyan,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // 👈 vertical center
            crossAxisAlignment: CrossAxisAlignment.center, //
            children: [
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Price",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: discountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Enter Discount (%)",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: calculateDiscount,
                child: Text("Calculate"),
              ),
              SizedBox(height: 20),
              if (finalPrice != null)
                Text(
                  "Final Price: ${finalPrice!.toStringAsFixed(2)}",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
