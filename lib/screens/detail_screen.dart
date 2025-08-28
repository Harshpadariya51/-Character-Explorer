import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/character.dart';
import '../controllers/favorites_controller.dart';

class DetailScreen extends StatelessWidget {
  final Character character;
  DetailScreen({super.key, required this.character});

  final FavoritesController favController = Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    var isFav = favController.isFavorite(character).obs;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(character.name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  character.image,
                  height: 250,
                  width: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Obx(() => Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Text(
                        "Status: ",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: character.status == "Alive"
                            ? Colors.green
                            : character.status == "Dead"
                            ? Colors.red
                            : Colors.grey,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        character.status,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isFav.value
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: isFav.value ? Colors.red : Colors.grey,
                    size: 30,
                  ),
                  onPressed: () {
                    favController.toggleFavorite(character);
                    isFav.value = !isFav.value;
                  },
                ),
              ],
            )),
            const Divider(height: 30),
            infoRow("Species", character.species),
            infoRow("Gender", character.gender),
            infoRow("Origin", character.origin),
            infoRow("Location", character.location),
            infoRow("Episodes", character.episodeCount.toString()),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Text(
            "$title: ",
            style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
