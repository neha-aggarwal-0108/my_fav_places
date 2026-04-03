import 'package:flutter/material.dart';
import 'package:flutter_projects/models/fav_place.dart';
import 'package:flutter_projects/providers/fav_place_provider.dart';
import 'package:flutter_projects/screens/add_fav_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fav_details_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  void _showWelcomeDialogue() {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text(
              'Welcome',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            content: const Text(
                'Thanks for installing App \nTake a photo \nAdd a note'),
            actions: [
              TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text('Ok, Got it!'))
            ],
          );
        });
  }

  Future<void> _checkFirstVisit() async {
    final prefs = await SharedPreferences.getInstance();
    // first time getBool return null to true jaega or next visit pr firstVisit ki value false rahegi to if execute  hi nhi hogaj
    final bool isFirstVisit = prefs.getBool('isFirstTime') ?? true;
    if (isFirstVisit) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showWelcomeDialogue();
      });
      prefs.setBool('isFirstTime', false);
    }
  }

  @override
  void initState() {
    // initState() runs only once when the widget is inserted into the widget tree
    // initialize data when the widget is created for the first time.
    super.initState();
    // to run after the widget builder(UI builder)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkFirstVisit();
    });
  }

  @override
  Widget build(BuildContext context) {
    List<FavPlace> favPlaces = ref.watch(favProvider);
    return Scaffold(
      appBar: AppBar(
        title: Center(
            child: Text(
          'Favourite Places',
          style: Theme.of(context).textTheme.bodyLarge,
        )),
      ),
      body: favPlaces.isEmpty
          ? Center(
              child: Text(
              'No Favourite Places Yet',
              style: Theme.of(context).textTheme.bodyMedium,
            ))
          : ListView.builder(
              itemCount: favPlaces.length,
              itemBuilder: (context, index) {
                final FavPlace favPlace= favPlaces[index];
                return InkWell(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (context)=>FavDetailsScreen(favPlace: favPlace)));
                  },
                  child: Card(
                    margin: EdgeInsets.all(10),
                    child: ListTile(
                      leading: Image.file(favPlace.image,width: 50,height: 50,fit: BoxFit.cover,),
                      tileColor: Colors.yellow[200],
                      title: Text(favPlace.title),
                      subtitle: Text(favPlace.note),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete,color: Colors.red,),
                        onPressed: (){
                          ref.read(favProvider.notifier).removePlace(favPlace);
                        },
                      ),
                    ),
                  ),
                );
                  /*Card(
                    margin: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.file(favPlace.image,
                            width: double.infinity,
                            height: 200,fit: BoxFit.cover,),
                        ),
                        Text(favPlace.title),
                        Text(favPlace.note),
                      ],
                    ),
                  );*/
              }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => AddFavScreen()));
          // Navigator.push(context, MaterialPageRoute(builder: (context)=>AddFavScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
