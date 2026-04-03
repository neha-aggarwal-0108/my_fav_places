import 'package:flutter/material.dart';
import 'package:flutter_projects/models/fav_place.dart';
import 'package:flutter_projects/providers/fav_place_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
class FavDetailsScreen extends ConsumerWidget {
  final FavPlace favPlace;
  const FavDetailsScreen({super.key,required this.favPlace});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    List<FavPlace> place=ref.watch(favProvider);
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(favPlace.title,style: Theme.of(context).textTheme.bodyLarge,)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          
          children: [

            Image.file(favPlace.image,height: 300,fit: BoxFit.cover,width: double.infinity,),
            const SizedBox(height: 20,),
            Text(favPlace.title,style: Theme.of(context).textTheme.bodyLarge,),
            const SizedBox(height: 20,),
            Text(favPlace.note)
          ],
        ),
      ),
    );
  }
}
