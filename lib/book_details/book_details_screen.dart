import 'package:booksy_app4b/model/book.dart';
import 'package:booksy_app4b/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// La paqueteria bloc nos sirve para manejar un estado en Flutter separando la logica del diseño del funcionamiento

class BookDetailsScreen extends StatelessWidget {
  final Book _book;
  const BookDetailsScreen(this._book, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalle del libro')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            BookCoverWidget(_book.coverUrl), //Aqui empieza el avance 6
            BookInfoWidget(_book.title, _book.autor, _book.description),
            BookActionsWidget(_book.id),
          ],
        ),
      ),
    );
  }
}

class BookActionsWidget extends StatelessWidget {
  final String bookId;
  const BookActionsWidget(this.bookId, {super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookshelfBoc, BookshelfState>(
      //El BlocBuilder permitira construir las pantallas donde surjan cambios
      builder: (context, BookshelfState) {
        var action = () => _addToBookshelf(context, bookId); //Variable para llamar automaticamente el metodo para añadir un libro al estante
        var label = "Agregar a mi estante"; // Variable que agregara el mensaje
        var color = const Color.fromARGB(255, 198, 253, 200); //Variable para agregar un estilo al los elevatedButton

        //Se agrega una condición para retornar un elevatedButton
        if (BookshelfState.bookIds.contains(bookId)) {
          action = () => _removeToBookshelf(context, bookId);
          label = "Quitar de mi estante";
          color = const Color.fromARGB(255, 255, 179, 174);
        }

        return ElevatedButton(onPressed: action, 
        child: Text(label), style: 
        ElevatedButton.styleFrom(backgroundColor: color),
        );
      },
    );
  }

  //Metodo creado para el _addToBookshelf y poder agregar un libro
  void _addToBookshelf(BuildContext context, String bookId) {
    var bookshelfBloc = context.read<BookshelfBoc>(); // Contendra el estado de nuestro bloc

    //Mandamos a llamar la variable de nuestro BookshelfBoc que ya evento se llamara del bloc
    bookshelfBloc.add(AddBookToBookshelf(bookId));
  }
  
  void _removeToBookshelf(BuildContext context, String bookId) {
    var bookshelfBloc = context.read<BookshelfBoc>();

    bookshelfBloc.add(RemoveBookFromBookshelf(bookId));
  }
}

//Se crea el widget BookInfoWidget
class BookInfoWidget extends StatelessWidget {
  //Definición de variables y contructores
  final String _title;
  final String _autor;
  final String _description;

  const BookInfoWidget(
    this._title,
    this._autor,
    this._description, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20, left: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            _title,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            _autor,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
          ),
          SizedBox(height: 25),
          Text(_description, style: TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}

//Se crea el widget para BookCoverWidget
class BookCoverWidget extends StatelessWidget {
  final String _coverUrl;
  const BookCoverWidget(this._coverUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    final url = _coverUrl.trim().replaceAll('"', '');
    return Container(
      margin: const EdgeInsets.only(top: 20, bottom: 20),
      width: 230,
      child: url.startsWith('http') ? 
      Image.network(url, fit: BoxFit.cover,)
      : Image.asset(_coverUrl, fit: BoxFit.cover,),
      
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(
              255,
              0,
              0,
              0,
            ).withOpacity(0.3), // Para la transparencia
            spreadRadius: 4, //Para degradado de un color
            blurRadius: 20, //Para difuminar el color
          ),
        ],
      ),
    );
  }
}
