import 'package:flutter/material.dart';

class CategoryDrawer extends StatelessWidget {
  const CategoryDrawer({super.key});

  // Helper method to create a sub-category list tile
  Widget _buildSubCategory(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0),
      child: ListTile(
        title: Text(title),
        onTap: () {
          // TODO: Handle sub-category tap
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
            ),
            child: Text(
              'Shop by Category',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),

          // 1. Main Home Category
          ExpansionTile(
            title: const Text('Home'),
            children: <Widget>[
              _buildSubCategory(context, 'Furnishing & Personal Wear'),
              _buildSubCategory(context, 'Bags & Travel Luggage'),
              _buildSubCategory(context, 'Furniture'),
              _buildSubCategory(context, 'Bathroom & Laundry'),
              _buildSubCategory(context, 'Decor & Gifting'),
              _buildSubCategory(context, 'Games, Toys & Activities'),
              _buildSubCategory(context, 'Home Needs'),
            ],
          ),

          // 2. Biscuits, Drinks & Packaged Foods
          ExpansionTile(
            title: const Text('Biscuits, Drinks & Packaged Foods'),
            children: <Widget>[
              _buildSubCategory(context, 'Chips & Namkeens'),
              _buildSubCategory(context, 'Ice Cream & Frozen'),
              _buildSubCategory(context, 'Biscuits & Cookies'),
              _buildSubCategory(context, 'Chocolates & Candies'),
              _buildSubCategory(context, 'Indian Sweets'),
              _buildSubCategory(context, 'Drinks & Juices'),
              _buildSubCategory(context, 'Breakfast Cereals'),
              _buildSubCategory(context, 'Noodles, Pasta & Vermicelli'),
              _buildSubCategory(context, 'Ready To Cook & Eat'),
              _buildSubCategory(context, 'Spread, Sauces & Ketchup'),
              _buildSubCategory(context, 'Pickles, Chutney & Flavouring'),
              _buildSubCategory(context, 'Tea & Coffee'),
            ],
          ),

          // 3. Fruits & Vegetables
          ExpansionTile(
            title: const Text('Fruits & Vegetables'),
            children: <Widget>[
              _buildSubCategory(context, 'Fresh Fruits'),
              _buildSubCategory(context, 'Basic Vegetables'),
              _buildSubCategory(context, 'Roots, Herbs & Others'),
              _buildSubCategory(context, 'Premium Fruits & Vegetables'),
            ],
          ),

          // 4. Disposables
          ExpansionTile(
            title: const Text('Disposables'),
            children: <Widget>[
              _buildSubCategory(context, 'Food Wrapping Essentials'),
              _buildSubCategory(context, 'Home Hygiene'),
              _buildSubCategory(context, 'Plates & Cutlery'),
              _buildSubCategory(context, 'Tissues & Napkins'),
            ],
          ),

          // Other categories
          ListTile(title: const Text('Cooking Essentials'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Dairy & Bakery'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Personal Care'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Beauty'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Mom & Baby Care'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Kitchenware'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Tableware'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('School, Office & Stationery'), onTap: () => Navigator.pop(context)),
          ExpansionTile(
            title: const Text('Crafts of India'),
            children: <Widget>[
              _buildSubCategory(context, 'Kitchenware'),
              _buildSubCategory(context, 'Bathroom & Laundry Accessories'),
              _buildSubCategory(context, 'Tableware'),
              _buildSubCategory(context, 'Pooja Needs'),
              _buildSubCategory(context, 'Art, Craft & Hobby'),
              _buildSubCategory(context, 'Other Stationery'),
              _buildSubCategory(context, 'Notebooks & Paper Products'),
              _buildSubCategory(context, 'Bottles, Boxes & Containers'),
            ],
          ),
          ListTile(title: const Text('Gifts & Hampers'), onTap: () => Navigator.pop(context)),
          ListTile(title: const Text('Fashion Jewellery'), onTap: () => Navigator.pop(context)),
          ExpansionTile(
            title: const Text('Home Needs'), // Previously 'Home'
            children: <Widget>[
              _buildSubCategory(context, 'Dishwash'),
              _buildSubCategory(context, 'Detergents & Cleaners'),
              _buildSubCategory(context, 'Fresheners & Repellents'),
              _buildSubCategory(context, 'Home & Cleaning Tools'),
              _buildSubCategory(context, 'Pooja Needs'),
              _buildSubCategory(context, 'Basic Electricals'),
              _buildSubCategory(context, 'Shoe Care'),
            ],
          ),
        ],
      ),
    );
  }
}
