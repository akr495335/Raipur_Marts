import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Dummy data for items in the cart
  final List<Map<String, dynamic>> _cartItems = [
    {
      'name': 'Sample Product 1',
      'price': 499.00,
      'quantity': 1,
      'image': 'Icons.image', // Placeholder
      'delivery_estimate': 'Tomorrow'
    },
    {
      'name': 'Sample Product 2',
      'price': 799.00,
      'quantity': 2,
      'image': 'Icons.image', // Placeholder
      'delivery_estimate': 'In 2 days'
    },
  ];

  void _changeQuantity(int index, int newQuantity) {
    if (newQuantity > 0) {
      setState(() {
        _cartItems[index]['quantity'] = newQuantity;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: _cartItems.length,
            itemBuilder: (context, index) {
              final item = _cartItems[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.image, size: 60), // Product image placeholder
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text('Estimated delivery: ${item['delivery_estimate']}'),
                                Text('\$${item['price'].toStringAsFixed(2)}', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => _changeQuantity(index, item['quantity'] - 1)),
                          Text('${item['quantity']}'),
                          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => _changeQuantity(index, item['quantity'] + 1)),
                          IconButton(icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => setState(() => _cartItems.removeAt(index))),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        // Promo code section
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Enter Promo Code',
              suffixIcon: ElevatedButton(
                onPressed: () {},
                child: const Text('Apply'),
              ),
              border: const OutlineInputBorder(),
            ),
          ),
        ),
        // This part is removed as it was in a BottomAppBar. Consider adding it back differently if needed.
      ],
    );
  }
}
