import 'package:get/get.dart';
import '../models/character.dart';
import '../services/firebase_service.dart';
import 'package:flutter/material.dart';

class FavoritesController extends GetxController {
  RxList<Character> favorites = <Character>[].obs;

  @override
  void onInit() {
    super.onInit();
    FirebaseService.getFavorites().listen((list) {
      favorites.value = list;
    });
  }

  bool isFavorite(Character character) {
    return favorites.any((c) => c.id == character.id);
  }

  void toggleFavorite(Character character) async {
    if (isFavorite(character)) {
      await FirebaseService.removeFavorite(character);
      Get.snackbar(
        'Removed',
        '${character.name} removed from favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.grey.shade800,
        colorText: Colors.white,
      );
    } else {
      await FirebaseService.addFavorite(character);
      Get.snackbar(
        'Added',
        '${character.name} added to favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade700,
        colorText: Colors.white,
      );
    }
  }
}
