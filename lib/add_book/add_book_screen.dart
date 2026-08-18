import 'dart:io';

import 'package:booksy_app4b/add_book/take_picture_screen.dart';
import 'package:booksy_app4b/services/books_service.dart';
import 'package:booksy_app4b/state.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddBookScreen extends StatelessWidget {
  const AddBookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text('Agregar nuevo libro'),
      ),
      body: AddBookForm(),
    );
  }
}

class AddBookForm extends StatefulWidget {
  const AddBookForm({super.key});

  @override
  State<AddBookForm> createState() {
    return AddBookFormState();
  }
}

class AddBookFormState extends State<AddBookForm> {
  final titleFieldController = TextEditingController(); // Controlador para leer los datos del campo de textos
  final autorFieldController = TextEditingController();
  final summaryFieldController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); //Clave global para el formulario, el globalkey permite identificar de manera unica el formulario
  bool _savingBook = false; // Variable para indicar si se esta guardando el libro
  String? _imagePath;

  @override
  Widget build(BuildContext context) {
    if(_savingBook){
      return Center(child: CircularProgressIndicator());
    }
    return SingleChildScrollView(
      child: Form(
        key: _formKey, 
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(children: [
            TextFormField(
              controller: titleFieldController, //Asignacion del controlador al campo de texto
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Título',
              ),
              validator: (value){
                if(value == null || value.isEmpty){ // Validacion para que el campo no este vacio, el .isEmpty verifica si la cadena esta vacia
                  return 'Por favor ingresa el título del libro';
                }
                return null;
              },
            ),
            TextFormField(
              controller: autorFieldController,
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Autor',
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return 'Por favor ingresa el nombre del autor';
                }
                return null;
              },
            ),
            TextFormField(
              controller: summaryFieldController,
              decoration: const InputDecoration(
                border: UnderlineInputBorder(),
                labelText: 'Resumen',
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 30, bottom: 30 ),
              child: GestureDetector(
                onTap: (){
                  // Acción al tocar la imagen (por ejemplo, abrir la cámara)
                  _navigateTakePictureScreen(context);
                },
                child: SizedBox(
                  child: _getImageWidget(context), 
                  width: 130,),
              ),
            ),
            ElevatedButton(
              onPressed: (){
                if(_formKey.currentState!.validate()){ //El validate permite validar todos los campos del formulario
                  _saveBook(context);
                } 
            },
            child: Text('Guardar'))
          ],
          ),
        ),
      ),
    );
  }
  
  void _saveBook(BuildContext context) async {
    var title = titleFieldController.text; //El .text permite obtener el valor del campo de texto 
    var autor = autorFieldController.text;
    var summary = summaryFieldController.text;
    setState(() { // El setState permite actualizar el estado del widget
      _savingBook = true;
    });
    var newBookId = await BooksService().saveBook(title, autor, summary);
    if(_imagePath != null){
      String imageUrl = await BooksService().uploadBookCover(_imagePath, newBookId);
      await BooksService().updateCoverBook(newBookId, imageUrl);
    }
    var bookshelfBloc = context.read<BookshelfBoc>();
    bookshelfBloc.add(AddBookToBookshelf(newBookId));
    Navigator.pop(context);
  }
  
  void _navigateTakePictureScreen(BuildContext context) async {
    var result = await Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => const TakePictureScreen()));
      setState(() {
        _imagePath= result;
      });
  }
  
  Widget? _getImageWidget(BuildContext context) {
    if(_imagePath == null){
      return Image.asset('assets/images/take_picture.png');
    }else{
      return Image.file(File(_imagePath!));
    }
  }
}