import 'package:flutter/material.dart';

import '../models/pet_model.dart';
import '../services/api_service.dart';

class PetProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Pet> pets = [];

  bool isLoading = false;
  String errorMessage = '';

  Future<void> fetchPets() async {
    isLoading = true;
    notifyListeners();

    try {
      pets = await _apiService.fetchPets();
      errorMessage = '';
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addPet(Pet pet) async {
    try {
      await _apiService.addPet(pet);
      await fetchPets();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> updatePet(Pet pet) async {
    try {
      await _apiService.updatePet(pet);
      await fetchPets();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<void> deletePet(String id) async {
    try {
      await _apiService.deletePet(id);
      await fetchPets();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}