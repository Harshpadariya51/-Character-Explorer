import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/character.dart';

class FirebaseService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static String? get uid => FirebaseAuth.instance.currentUser?.uid;

  static Future<void> addFavorite(Character character) async {
    if (uid == null) return;
    await _db.collection('users').doc(uid)
        .collection('favorites')
        .doc(character.id.toString())
        .set(characterToMap(character));
  }

  static Future<void> removeFavorite(Character character) async {
    if (uid == null) return;
    await _db.collection('users').doc(uid)
        .collection('favorites')
        .doc(character.id.toString())
        .delete();
  }

  static Stream<List<Character>> getFavorites() {
    if (uid == null) return const Stream.empty();
    return _db.collection('users').doc(uid)
        .collection('favorites')
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) {
      Map<String, dynamic> data = doc.data();
      data['id'] = data['id'].toString(); // ensure String
      return Character.fromJson(data);
    }).toList());
  }


  static Map<String, dynamic> characterToMap(Character c) {
    return {
      "id": c.id.toString(), // save as string
      "name": c.name,
      "status": c.status,
      "species": c.species,
      "gender": c.gender,
      "image": c.image,
      "origin": c.origin,
      "location": c.location,
      "episodeCount": c.episodeCount,
    };
  }
}
