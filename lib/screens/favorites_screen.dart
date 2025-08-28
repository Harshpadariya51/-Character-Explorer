import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorites_controller.dart';
import 'detail_screen.dart';
import '../services/remote_config_service.dart';

class FavoritesScreen extends StatelessWidget {
  FavoritesScreen({super.key});
  final FavoritesController favController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Characters")),
      body: Obx(() {
        if (favController.favorites.isEmpty) {
          return const Center(child: Text("No favorites added yet."));
        }

        return ListView.builder(
          itemCount: favController.favorites.length,
          itemBuilder: (context, index) {
            final character = favController.favorites[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(character.image),
                ),
                title: Text(character.name),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Status: ${character.status}"),
                    if (RemoteConfigService.showEpisodeCount())
                      Text("Episodes: ${character.episodeCount}"),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete Favorite'),
                        content: Text('Are you sure you want to delete ${character.name}?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(), // Cancel
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              favController.toggleFavorite(character); // Delete
                              Navigator.of(context).pop(); // Close dialog
                            },
                            child: const Text('Delete', style: TextStyle(color: Colors.red)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                onTap: () => Get.to(() => DetailScreen(character: character)),
              ),
            );
          },
        );
      }),
    );
  }
}
