import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../services/dish_service.dart';

class DishSearchScreen extends StatefulWidget {
  const DishSearchScreen({super.key});

  @override
  State<DishSearchScreen> createState() => _DishSearchScreenState();
}

class _DishSearchScreenState extends State<DishSearchScreen> {
  final DishService _dishService = DishService();
  final TextEditingController _searchController = TextEditingController();
  List<Dish> _searchResults = [];
  bool _isLoading = false;

  Future<void> _search() async {
    if (_searchController.text.isEmpty) return;

    setState(() => _isLoading = true);
    try {
      final results = await _dishService.searchDishes(_searchController.text);
      setState(() {
        _searchResults = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Hiba: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fogások Keresése'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      labelText: 'Keresés név vagy kategória alapján',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _search(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _search,
                  child: const Text('Keresés'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final dish = _searchResults[index];
                      return ListTile(
                        title: Text(dish.name),
                        subtitle: Text('${dish.category} - ${dish.price} Ft'),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
