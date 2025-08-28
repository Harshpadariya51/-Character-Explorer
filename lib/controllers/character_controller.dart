import 'package:get/get.dart';
import '../models/character.dart';
import '../services/api_service.dart';

class CharacterController extends GetxController {
  RxBool isLoading = true.obs;
  RxList<Character> characters = <Character>[].obs;
  RxInt page = 1.obs;
  RxBool hasMore = true.obs;

  RxString searchQuery = ''.obs;
  RxString statusFilter = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCharacters();
  }

  // Pagination fetch
  void fetchCharacters() async {
    if (!hasMore.value) return;
    try {
      isLoading(true);
      var newCharacters = await ApiService.fetchCharacters(page: page.value);
      if (newCharacters.isEmpty) {
        hasMore(false);
      } else {
        characters.addAll(newCharacters);
        page.value++;
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }

  List<Character> get filteredCharacters {
    return characters.where((c) {
      final matchesSearch = c.name.toLowerCase().contains(searchQuery.value.toLowerCase());
      final matchesStatus = statusFilter.value == 'All' || c.status.toLowerCase() == statusFilter.value.toLowerCase();
      return matchesSearch && matchesStatus;
    }).toList();
  }
}
