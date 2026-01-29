import 'package:flutter/material.dart';
import '../MockData/Service.dart';
import '../models/AgentModel.dart';
import '../models/ProductModel.dart';
import '../models/SaleModel.dart';

class RecordSaleScreen extends StatefulWidget {
  const RecordSaleScreen({super.key});

  @override
  State<RecordSaleScreen> createState() => _RecordSaleScreenState();
}

class _RecordSaleScreenState extends State<RecordSaleScreen> {
  Agent? selectedAgent;
  Product? selectedProduct;
  final quantityController = TextEditingController();
  final priceController = TextEditingController();

  double get calculatedCommission {
    if (selectedProduct == null ||
        quantityController.text.isEmpty ||
        priceController.text.isEmpty) {
      return 0;
    }

    final qty = int.tryParse(quantityController.text) ?? 0;
    final price = double.tryParse(priceController.text) ?? 0;

    return qty * price * (selectedProduct!.commissionRate / 100);
  }

  void saveSale() {
    final qty = int.tryParse(quantityController.text);
    final price = double.tryParse(priceController.text);

    if (selectedAgent == null ||
        selectedProduct == null ||
        qty == null ||
        price == null ||
        qty <= 0 ||
        price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid input')),
      );
      return;
    }

    sales.add(
      Sale(
        agent: selectedAgent!,
        product: selectedProduct!,
        quantity: qty,
        unitPrice: price,
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sale recorded')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Record Sale',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple, // AppBar color
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Agent dropdown
              DropdownButtonFormField<Agent>(
                decoration: InputDecoration(
                  labelText: 'Select Agent',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                hint: const Text('Select Agent'),
                items: agents
                    .map(
                      (a) => DropdownMenuItem(
                    value: a,
                    child: Text(a.name),
                  ),
                )
                    .toList(),
                onChanged: (value) => setState(() => selectedAgent = value),
              ),
              const SizedBox(height: 16),

              // Product dropdown
              DropdownButtonFormField<Product>(
                decoration: InputDecoration(
                  labelText: 'Select Product',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                hint: const Text('Select Product'),
                items: products
                    .map(
                      (p) => DropdownMenuItem(
                    value: p,
                    child: Text(p.name),
                  ),
                )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedProduct = value;
                    priceController.text =
                        value?.basePrice.toString() ?? '';
                  });
                },
              ),
              const SizedBox(height: 16),

              // Quantity field
              TextField(
                controller: quantityController,
                decoration: InputDecoration(
                  labelText: 'Quantity',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 16),

              // Unit price field
              TextField(
                controller: priceController,
                decoration: InputDecoration(
                  labelText: 'Unit Price',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 20),

              // Commission text
              Text(
                'Commission: ${calculatedCommission.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green, // Commission text color
                ),
              ),
              const SizedBox(height: 24),

              // Save Sale button with gradient
              SizedBox(
                width: double.infinity,
                height: 50,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.purple, Colors.purpleAccent],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: saveSale,
                      child: const Center(
                        child: Text(
                          'Save Sale',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
