import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();

  // Data structure for categories on the home page
  final List<Map<String, dynamic>> _categories = [
    {
      'name': 'Disposables',
      'icon': Icons.layers_clear,
      'subCategories': [
        'Food Wrapping Essentials',
        'Home Hygiene',
        'Plates & Cutlery',
        'Tissues & Napkins'
      ]
    },
    {
      'name': 'Fruits',
      'icon': Icons.spa,
      'subCategories': [
        'Fresh Fruits',
        'Basic Vegetables',
        'Roots, Herbs & Others',
        'Premium Fruits & Vegetables'
      ]
    },
    {
      'name': 'Cooking',
      'icon': Icons.soup_kitchen,
      'subCategories': ['Oils & Ghee', 'Spices & Masalas', 'Flours & Grains', 'Sugar & Salt']
    },
    {
      'name': 'Dairy',
      'icon': Icons.icecream,
      'subCategories': ['Milk & Cream', 'Butter & Cheese', 'Bread & Buns', 'Cakes & Pastries']
    },
    {
      'name': 'Personal Care',
      'icon': Icons.face,
      'subCategories': ['Soaps & Body Wash', 'Shampoos & Conditioners', 'Oral Care', 'Deodorants']
    },
    {
      'name': 'Beauty',
      'icon': Icons.auto_awesome,
      'subCategories': ['Skincare', 'Makeup', 'Hair Care', 'Fragrances']
    },
    {
      'name': 'Baby Care',
      'icon': Icons.child_friendly,
      'subCategories': ['Diapers & Wipes', 'Baby Food', 'Baby Skin Care', 'Maternity Care']
    },
    {
      'name': 'Kitchen',
      'icon': Icons.kitchen,
      'subCategories': ['Cookware', 'Storage & Containers', 'Kitchen Tools', 'Appliances']
    },
  ];

  // State to track the currently selected category index
  int? _selectedIndex;

  void _onCategorySelected(int index) {
    if (_categories[index]['subCategories'].isEmpty) {
      setState(() {
        _selectedIndex = null;
      });
      return;
    }

    setState(() {
      if (_selectedIndex == index) {
        _selectedIndex = null;
      } else {
        _selectedIndex = index;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Daily Deals Banner/Slider
          SizedBox(
            height: 200,
            child: PageView(
              controller: _pageController,
              children: [
                Container(color: Colors.red, child: const Center(child: Text('Deal 1', style: TextStyle(color: Colors.white, fontSize: 20)))),
                Container(color: Colors.green, child: const Center(child: Text('Deal 2', style: TextStyle(color: Colors.white, fontSize: 20)))),
                Container(color: Colors.blue, child: const Center(child: Text('Deal 3', style: TextStyle(color: Colors.white, fontSize: 20)))),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Categories Grid
          GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              return GestureDetector(
                onTap: () => _onCategorySelected(index),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: _selectedIndex == index ? Colors.deepPurple.shade100 : Colors.grey.shade200,
                      child: Icon(category['icon'], color: Colors.deepPurple),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      category['name'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              );
            },
          ),

          // Conditionally display sub-categories
          if (_selectedIndex != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12.0),
              color: Colors.grey[200],
              child: Wrap(
                spacing: 8.0,
                runSpacing: 4.0,
                children: (_categories[_selectedIndex!]['subCategories'] as List<String>).map((subCat) {
                  return Chip(label: Text(subCat));
                }).toList(),
              ),
            ),

          const SizedBox(height: 10),

          // Product List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) {
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.shopping_basket),
                  title: Text('Product ${index + 1}'),
                  subtitle: const Text('Product description and price'),
                  trailing: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Add'),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
