import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/character_controller.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/auth_controller.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatelessWidget {
  final CharacterController controller = Get.put(CharacterController());
  final FavoritesController favController = Get.put(FavoritesController());
  final AuthController authController = Get.put(AuthController());
  final ScrollController scrollController = ScrollController();

  HomeScreen({super.key}) {
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
          scrollController.position.maxScrollExtent) {
        controller.fetchCharacters();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Character Explorer",style: TextStyle(fontWeight: FontWeight.bold),),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.to(() => FavoritesScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        child: const Text('Cancel')),
                    TextButton(
                        onPressed: () => Navigator.of(context).pop(true),
                        child: const Text('Logout')),
                  ],
                ),
              );
              if (confirm == true) {
                authController.signOut();
              }
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(11.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search by name',
                      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15))),
                      prefixIcon: Icon(Icons.search,),
                    ),
                    onChanged: (value) => controller.searchQuery.value = value,
                  ),
                ),
                const SizedBox(width: 8),
                // Status Dropdown
                Obx(() => DropdownButton<String>(
                  value: controller.statusFilter.value,
                  items: const [
                    DropdownMenuItem(value: 'All', child: Text('All')),
                    DropdownMenuItem(value: 'Alive', child: Text('Alive')),
                    DropdownMenuItem(value: 'Dead', child: Text('Dead')),
                    DropdownMenuItem(
                        value: 'unknown', child: Text('Unknown')),
                  ],
                  onChanged: (value) {
                    if (value != null) controller.statusFilter.value = value;
                  },
                )),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() {
        final characters = controller.filteredCharacters;
        if (controller.isLoading.value && characters.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return GridView.builder(
          controller: scrollController,
          padding: const EdgeInsets.all(8),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.69,
          ),
          itemCount: characters.length,
          itemBuilder: (context, index) {
            final char = characters[index];
            return GestureDetector(
              onTap: () => Get.to(() => DetailScreen(character: char)),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 4,
                child: Column(
                  children: [
                    Hero(
                      tag: char.image,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16)),
                        child: Image.network(char.image,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(char.name,
                              style:
                              const TextStyle(fontWeight: FontWeight.bold,fontSize: 15)),
                          Text(char.gender),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.circle,
                                  size: 10,
                                  color: char.status == "Alive"
                                      ? Colors.green
                                      : char.status == "Dead"
                                      ? Colors.red
                                      : Colors.grey),
                              const SizedBox(width: 6),
                              Text(char.status),
                              const Spacer(),
                              Obx(() {
                                final isFav = favController.isFavorite(char);
                                return IconButton(
                                  icon: Icon(
                                      isFav
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: isFav ? Colors.red : null),
                                  onPressed: () {
                                    favController.toggleFavorite(char);
                                  },
                                );
                              }),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
