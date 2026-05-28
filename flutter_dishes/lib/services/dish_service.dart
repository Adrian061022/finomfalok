import 'package:dio/dio.dart';
import '../models/dish.dart';

class DishService {
  final Dio _dio = Dio();
  final String baseUrl = 'http://localhost/finomfalok/backend/public/api';

  Future<List<Dish>> fetchDishes() async {
    try {
      final response = await _dio.get('$baseUrl/dishes');
      final List<dynamic> data = response.data;
      return data.map((json) => Dish.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Hiba a fogások lekérésekor: $e');
    }
  }

  Future<List<Dish>> searchDishes(String query) async {
    try {
      final response = await _dio.get('$baseUrl/dishes/search/$query');
      final List<dynamic> data = response.data;
      return data.map((json) => Dish.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Hiba a keresés során: $e');
    }
  }

  Future<void> addDish(Dish dish) async {
    try {
      await _dio.post('$baseUrl/dishes', data: dish.toJson());
    } catch (e) {
      throw Exception('Hiba a fogás hozzáadásakor: $e');
    }
  }

  Future<void> updateDish(int id, Dish dish) async {
    try {
      await _dio.put('$baseUrl/dishes/$id', data: dish.toJson());
    } catch (e) {
      throw Exception('Hiba a fogás módosításakor: $e');
    }
  }

  Future<void> deleteDish(int id) async {
    try {
      await _dio.delete('$baseUrl/dishes/$id');
    } catch (e) {
      throw Exception('Hiba a fogás törlésekor: $e');
    }
  }
}
