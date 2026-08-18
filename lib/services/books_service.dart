import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:booksy_app4b/model/book.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/rendering.dart';

class BooksService {
  // la variable normal unicamente para un objeto y estaticas que provienen de la misma clase y puede ser compartida en esa misma clase

  final booksRef = FirebaseFirestore.instance
      .collection('books')
      .withConverter(
        fromFirestore: (snapshot, _) =>
            Book.fromJson(snapshot.id, snapshot.data()!),
        toFirestore: (book, _) => book.toJson(),
      );

  //INICIO
  Future<List<Book>> getLastBook() async {
    var result = await booksRef.limit(8).get().then((value) => value);
    List<Book> books = [];

    for (var doc in result.docs) {
      books.add(doc.data());
    }
    // Retornar los datos que se prometieron en la varible anterior junto al valor del mismo
    //return Future.value(books.sublist(0,3)); //Sublist: tomara parte de una lista indicandolas y crea una nueva, El punto representa una función

    //Future.delay permite esperar cierto tiempo ficticio para traer un valor
    return Future.value(books);
  }

  //MI ESTANTE
  Future<Book> getBook(String bookId) async {
    var result = await booksRef.doc(bookId).get().then((value) => value);
    if (result.exists) {
      return Future.value(result.data());
    }
    throw const HttpException('Libro no encontrado');
    /*return Future.delayed(const Duration(seconds: 4)).then(
      (value) => Future.value(
      books.firstWhere((bookElement) => bookElement.id == bookId))); */
  }

  Future<String> saveBook(String title, String autor, String summary) async {
    //El async permite que una función sea asincrona y retorne un Future en este caso un String
    var reference = FirebaseFirestore.instance.collection(
      'books',
    ); //Referencia a la coleccion de libros
    var result = await reference.add({
      'name': title,
      'autor': autor,
      'summary': summary,
    });
    return Future.value(result.id);
  }

  Future<String> uploadBookCover(String? imagePath, String newBookId) async {
    try {
      var newBookRef = 'books/$newBookId.png';
      File image = File(imagePath!);
      await firebase_storage.FirebaseStorage.instance
          .ref(newBookRef)
          .putFile(image);
      return firebase_storage.FirebaseStorage.instance
          .ref(newBookRef)
          .getDownloadURL();
    } on FirebaseException catch (e) {
      debugPrint(e.message);
      rethrow;
    }
  }

  Future<void> updateCoverBook(String newBookId, String imageUrl) {
    var reference = FirebaseFirestore.instance.collection('books').doc(newBookId);

    return reference.update({'coverUrl': imageUrl});
  }
}