import 'package:booksy_app4b/add_book/add_book_screen.dart';
import 'package:booksy_app4b/book_details/book_details_screen.dart';
import 'package:booksy_app4b/model/book.dart';
import 'package:booksy_app4b/services/books_service.dart';
import 'package:booksy_app4b/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookshelfScreen extends StatelessWidget {
  const BookshelfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookshelfBoc, BookshelfState>(
      //Permite reconstruir un bloc cada que el estado cambia
      builder: (context, BookshelfState) {
        var emptyListWidget = Center(
          child: Text(
            'Aún no tienes ningun libro en tu estante',
            style: TextStyle(fontSize: 20, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
        );
        var mainWidget = BookshelfState.bookIds.
        isEmpty
        ? emptyListWidget
        : MyBookGrid(BookshelfState.bookIds);
        
        return Column(
          children: [
            Expanded(child: mainWidget),
            ElevatedButton(
              onPressed: () {
                _navigateToAddBookScreen(context);
              },
              child: Text('Agregar nuevo libro'),
            ),
          ],
        );
      },
    );
  }
  
  void _navigateToAddBookScreen(BuildContext context) {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => const AddBookScreen(),
      ),
    );
  }
}

//Se agrego un stateless
class MyBookGrid extends StatelessWidget {
  final List<String> bookIds;
  const MyBookGrid(this.bookIds, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10, //permite dar espacios entre columnas
          mainAxisSpacing: 10, //Permite dat espacios entre filas
          childAspectRatio:
              0.6, //Permite controlar la proporcion de las celdas (las imagenes)
        ),
        itemCount: bookIds.length,
        itemBuilder: (context, index) {
          return BookCoverItem(bookIds[index]);
        },
      ),
    );
  }
}

class BookCoverItem extends StatefulWidget {
  final String _bookId;
  const BookCoverItem(this._bookId, {super.key});

  @override
  State<BookCoverItem> createState() => _BookCoverItemState();
}

class _BookCoverItemState extends State<BookCoverItem> {
  Book? _book;
  @override
  void initState() {
    super.initState();
    _getBook(widget._bookId);
  }

  void _getBook(String bookId) async {
    var book = await BooksService().getBook(bookId);
    setState(() {
      _book = book;
    });
  }

  Widget build(BuildContext context) {
    if (_book == null) {
      return Center(child: CircularProgressIndicator());
    }
    return InkWell(
      onTap: () {
        _openBookDetails(_book!, context);
      },
      child: Ink.image(
        fit: BoxFit.cover,
        //image: AssetImage(_book!.coverUrl,), //El signo de admiración se compromente a que si o si se mostrara algo
        image: _getImageWidget(_book!.coverUrl),
      ), //permite mandar a pintar algo que este llamando en este caso la imagen y fit permite ajustar la imagen dentro de su contenedor y el boxfit.cover para rellenar todo el cuadro de la imagen
    );
  }

  _openBookDetails(Book book, BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BookDetailsScreen(book)),
    ); //Navigator permite navegar entre pantallas y el push es navegar a otra pantalla sin cerra la pantalla anterior
  }

  ImageProvider _getImageWidget(String coverUrl) {
    final url = coverUrl.trim();
    return url.startsWith('http')
        ? NetworkImage(coverUrl)
        : AssetImage(url)
            as ImageProvider;
  }
}

//Ahora se configurara la app para obtener los datos desde un servidor usando llamadas asincronas
// estas funcionan en segundo plano en lo que se ejecutan otras cosas
