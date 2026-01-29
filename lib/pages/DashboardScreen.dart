import 'package:flutter/material.dart';
import '../MockData/Service.dart';
import 'AgentsListScreen.dart';
import 'ProductsScreen.dart';
import 'RecordSaleScreen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double get totalSalesAmount {
    return sales.fold(
      0,
          (sum, sale) => sum + (sale.quantity * sale.unitPrice),
    );
  }

  // Exit confirmation dialog
  Future<bool> _showExitConfirmationDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Exit'),
          content: const Text('Are you sure you want to exit the app?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false); // Stay in app
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(true); // Exit
              },
              child: const Text('Exit'),
            ),
          ],
        );
      },
    ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () => _showExitConfirmationDialog(context),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Commission Tracker',
            style: TextStyle(color: Colors.white), // Title text color
          ),
          backgroundColor: Colors.blue, // AppBar background color
          iconTheme: const IconThemeData(color: Colors.white), // Icons color if any
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Top summary cards
              Row(
                children: [
                  _summaryCard('Agents', agents.length.toString()),
                  _summaryCard('Products', products.length.toString()),
                ],
              ),
              _summaryCard(
                'Total Sales',
                totalSalesAmount.toString(),
              ),
              const SizedBox(height: 20),

              // View Agents & Record Sale in single row with gradient buttons
              Row(
                children: [
                  Expanded(
                    child: _gradientButton(
                      'View Agents',
                      Colors.blue,
                      Colors.lightBlueAccent,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AgentsListScreen()),
                        ).then((_) => setState(() {}));
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _gradientButton(
                      'Record Sale',
                      Colors.purple,
                      Colors.purpleAccent,
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const RecordSaleScreen()),
                        ).then((_) => setState(() {}));
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // View Products button below with card-like background
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ProductsScreen()),
                  );
                },
                child: Card(
                  color: Colors.orange[100],
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.list, color: Colors.orange),
                        SizedBox(width: 8),
                        Text(
                          'View Products',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ],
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

  // Summary card widget
  Widget _summaryCard(String title, String value,
      {bool fullWidth = false, double height = 100}) {
    return Expanded(
      flex: fullWidth ? 2 : 1,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          height: height,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }

  // Gradient button widget
  Widget _gradientButton(
      String text, Color start, Color end, VoidCallback onPressed) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [start, end]),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Center(
            child: Text(
              text,
              style:
              const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
