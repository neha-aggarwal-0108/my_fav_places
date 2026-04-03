import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_projects/providers/fav_place_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../models/fav_place.dart';

class AddFavScreen extends ConsumerStatefulWidget {
  const AddFavScreen({super.key});

  @override
  ConsumerState<AddFavScreen> createState() => _AddFavScreenState();
}

class _AddFavScreenState extends ConsumerState<AddFavScreen> {


  final TextEditingController _titleEditingController = TextEditingController();
  final TextEditingController _noteEditingController = TextEditingController();

    final ImagePicker _picker = ImagePicker();
    File? _selectedImageCamera;
    File? _selectedImageGallery;
    final _formKey = GlobalKey<FormState>();
    Future<void> pickImageCamera() async {
      //  open camera and click image
      //  use external package image_picker
      XFile? pickedImage = await _picker.pickImage(source: ImageSource.camera);

      if (pickedImage == null) return;
      setState(() {
        _selectedImageCamera = File(pickedImage.path);
      });
    }
    Future<void> pickImageGallery() async {
      //  open camera and click image
      //  use external package image_picker
      XFile? pickedImage = await _picker.pickImage(source: ImageSource.gallery);

      if (pickedImage == null) return;
      setState(() {
        _selectedImageGallery = File(pickedImage.path);
      });
    }

  void showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        elevation: 3,
      ),
    );
  }

    void _savePlace(){
      if(!_formKey.currentState!.validate()){
        showSnackBar('Fill All Details',Colors.red);
        return;
      }
      if(_selectedImageCamera==null&&_selectedImageGallery==null){
        showSnackBar('No Image Added',Colors.red);
        return;
      }
      ref.read(favProvider.notifier).addPlace(
        FavPlace(id: DateTime.now().toString(), title: _titleEditingController.text, note: _noteEditingController.text, image: (_selectedImageCamera?? _selectedImageGallery)!)
      );

      Navigator.of(context).pop();
      showSnackBar('Place Added',Colors.green);
    }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Favourite Place',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // _selectedImageCamera == null?
                         ElevatedButton(
                            onPressed: pickImageCamera,
                            style: Theme.of(context).elevatedButtonTheme.style,
                            child: const Text(
                              'Click Photo',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        // : Image.file(
                        //     _selectedImageCamera!,
                        //     height: 200,
                        //     width: double.infinity,
                        //     fit: BoxFit.cover,
                        //   ),

                    // _selectedImageGallery == null?
                         ElevatedButton(
                            onPressed: pickImageGallery,
                            style: Theme.of(context).elevatedButtonTheme.style,
                            child: const Text(
                              'Upload Photo',
                              style: TextStyle(color: Colors.white),
                            ),
                          )
                        // : Image.file(
                        //     _selectedImageGallery!,
                        //     height: 200,
                        //     width: double.infinity,
                        //     fit: BoxFit.cover,
                        //   ),
                  ],
                ),
            const SizedBox(height: 15,),
            //! represents that it is not null
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20) ,
                    child: _selectedImageCamera != null
                        ? Image.file(
                      _selectedImageCamera!,
                      fit: BoxFit.cover,
                    )
                        : _selectedImageGallery != null
                        ? Image.file(
                      _selectedImageGallery!,
                      fit: BoxFit.cover,
                    )
                        : const Center(
                      child: Text("No Image Selected"),
                    ),
                  ),
                ),
                const SizedBox(height: 15,),

                TextFormField(
                  controller: _titleEditingController,
                  decoration: InputDecoration(
                      labelText: 'Add Title',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20))),
                  //yaha value wo hogi jo user ne dali hogi
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Title";
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                TextFormField(
                  controller: _noteEditingController,
                  decoration: InputDecoration(
                      labelText: 'Add Note',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20))),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please Enter Note";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                TextButton(onPressed: ()=>Navigator.of(context).pop(), child: Text('Cancel',style: Theme.of(context).textTheme.bodyMedium!
                    .copyWith(color: Colors.red),),),
                ElevatedButton(onPressed: _savePlace, child: const Text('Save'))

                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
// ScaffoldMessenger.of(context).clearSnackBars();
// ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('No image added',),backgroundColor: Colors.red,elevation: 3,))