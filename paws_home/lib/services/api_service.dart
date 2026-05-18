import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/pet_model.dart';

class ApiService {
  static const String baseUrl = 'https://6a089ac8fa9b27c848fb2e55.mockapi.io/paws-home/api/v1/pets/pets';

  Future<List<Pet>> fetchPets() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Pet.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch pets');
    }
  }

   Future<void> addPet(Pet pet) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(pet.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to add pet');
    }
  }

  Future<void> updatePet(Pet pet) async {
    final response = await http.put(
      Uri.parse('$baseUrl/${pet.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(pet.toJson()),
    );

     if (response.statusCode != 200) {
      throw Exception('Failed to update pet');
    }
  }

  Future<void> deletePet(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to delete pet');
    }
  }
}
