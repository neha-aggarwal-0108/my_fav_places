import 'dart:io' show File;
import 'package:flutter_projects/models/fav_place.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavPlaceNotifier extends StateNotifier<List<FavPlace>>{
  FavPlaceNotifier() : super([]);

  void addPlace(FavPlace newPlace){
    state= [...state,newPlace];
  }
  void removePlace(FavPlace favPlace){
    state = state.where((f) => favPlace.id !=f.id).toList();
  }
  List<FavPlace> getFavPlace(){
    return List.from(state);
  }
}
final favProvider = StateNotifierProvider<FavPlaceNotifier,List<FavPlace>>((ref) => FavPlaceNotifier());