import 'package:flutter/material.dart';

class SearchResultsPage extends StatelessWidget {
  final String searchQuery;

  const SearchResultsPage({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    // For now, using dummy data.
    final List<String> searchResults = List.generate(10, (index) => 'Product for "$searchQuery" ${index + 1}');

    return Scaffold(
      appBar: AppBar(
        title: Text('Results for "$searchQuery"'),
      ),
      body: Column(
        children: [
          // Filter and Sort buttons
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Show sort options
                  },
                  icon: const Icon(Icons.sort),
                  label: const Text('Sort'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Show filter options
                  },
                  icon: const Icon(Icons.filter_list),
                  label: const Text('Filter'),
                ),
              ],
            ),
          ),
          const Divider(),
          // List of results
          Expanded(
            child: ListView.builder(
              itemCount: searchResults.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: ListTile(
                    leading: const Icon(Icons.image), // Placeholder for product image
                    title: Text(searchResults[index]),
                    subtitle: const Text('★★★★☆ (123 reviews)\n\$XX.XX'),
                    isThreeLine: true,
                    trailing: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Add'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
