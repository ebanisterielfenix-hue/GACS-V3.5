
import 'package:flutter/material.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  final List<Map<String, dynamic>> items = [];

  final descriptionController = TextEditingController();
  final quantityController = TextEditingController();
  final priceController = TextEditingController();

  double get total {
    return items.fold(
      0,
      (sum, item) => sum + item['subtotal'],
    );
  }

  void addItem() {
    final description = descriptionController.text.trim();
    final quantity = double.tryParse(quantityController.text);
    final price = double.tryParse(priceController.text);

    if (description.isEmpty ||
        quantity == null ||
        price == null ||
        quantity <= 0 ||
        price < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verifica los datos del concepto.'),
        ),
      );
      return;
    }

    setState(() {
      items.add({
        'description': description,
        'quantity': quantity,
        'price': price,
        'subtotal': quantity * price,
      });
    });

    descriptionController.clear();
    quantityController.clear();
    priceController.clear();
  }

  void removeItem(int index) {
    setState(() {
      items.removeAt(index);
    });
  }

  @override
  void dispose() {
    descriptionController.dispose();
    quantityController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      appBar: AppBar(
        title: const Text('PRESUPUESTOS GACS'),
        backgroundColor: const Color(0xFF171717),
        foregroundColor: Colors.amber,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Nuevo presupuesto',
              style: TextStyle(
                color: Colors.amber,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            TextField(
              controller: descriptionController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Descripción del material o trabajo',
                labelStyle: TextStyle(color: Colors.amber),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: quantityController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Cantidad',
                labelStyle: TextStyle(color: Colors.amber),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Precio unitario',
                labelStyle: TextStyle(color: Colors.amber),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: addItem,
              icon: const Icon(Icons.add),
              label: const Text('AGREGAR CONCEPTO'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.all(15),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Detalle del presupuesto',
              style: TextStyle(
                color: Colors.amber,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;

              return Card(
                color: const Color(0xFF252525),
                child: ListTile(
                  title: Text(
                    item['description'],
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    '${item['quantity']} x \$${(item['price'] as double).toStringAsFixed(2)}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '\$${(item['subtotal'] as double).toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.amber),
                      ),
                      IconButton(
                        onPressed: () => removeItem(index),
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(18),
              color: const Color(0xFF292929),
              child: Text(
                'TOTAL: \$${total.toStringAsFixed(2)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
