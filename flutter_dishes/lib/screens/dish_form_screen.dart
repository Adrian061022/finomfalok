import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/dish.dart';
import '../services/dish_service.dart';

class DishFormScreen extends StatefulWidget {
  final Dish? dish;

  const DishFormScreen({super.key, this.dish});

  @override
  State<DishFormScreen> createState() => _DishFormScreenState();
}

class _DishFormScreenState extends State<DishFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final DishService _dishService = DishService();

  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _categoryController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.dish?.name ?? '');
    _descriptionController = TextEditingController(text: widget.dish?.description ?? '');
    _categoryController = TextEditingController(text: widget.dish?.category ?? '');
    _priceController = TextEditingController(text: widget.dish?.price.toString() ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _saveDish() async {
    if (_formKey.currentState!.validate()) {
      try {
        final dish = Dish(
          id: widget.dish?.id,
          name: _nameController.text,
          description: _descriptionController.text,
          category: _categoryController.text,
          price: double.parse(_priceController.text),
        );

        if (widget.dish == null) {
          await _dishService.addDish(dish);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Fogás sikeresen hozzáadva')),
            );
          }
        } else {
          await _dishService.updateDish(widget.dish!.id!, dish);
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Fogás sikeresen módosítva')),
            );
          }
        }
        if (mounted) Navigator.pop(context);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Hiba: $e')),
          );
        }
      }
    }
  }

  Future<void> _deleteDish() async {
    if (widget.dish?.id == null) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Megerősítés'),
        content: const Text('Biztosan törölni szeretnéd ezt a fogást?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Mégsem'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Törlés'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await _dishService.deleteDish(widget.dish!.id!);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Fogás sikeresen törölve')),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Hiba: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dish == null ? 'Új Fogás' : 'Fogás Szerkesztése'),
        actions: widget.dish != null
            ? [
                TextButton(
                  onPressed: _deleteDish,
                  child: const Text(
                    'Törlés',
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                  ),
                ),
              ]
            : null,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Név',
                border: OutlineInputBorder(),
              ),
              maxLength: 255,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'A név megadása kötelező';
                }
                if (value.length > 255) {
                  return 'A név maximum 255 karakter lehet';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Leírás',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _categoryController,
              decoration: const InputDecoration(
                labelText: 'Kategória',
                border: OutlineInputBorder(),
              ),
              maxLength: 50,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'A kategória megadása kötelező';
                }
                if (value.length > 50) {
                  return 'A kategória maximum 50 karakter lehet';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(
                labelText: 'Ár (Ft)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Az ár megadása kötelező';
                }
                final price = double.tryParse(value);
                if (price == null) {
                  return 'Érvényes számot adj meg';
                }
                if (price <= 0) {
                  return 'Az ár csak pozitív szám lehet';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveDish,
              child: Text(widget.dish == null ? 'Hozzáadás' : 'Módosítás'),
            ),
          ],
        ),
      ),
    );
  }
}
