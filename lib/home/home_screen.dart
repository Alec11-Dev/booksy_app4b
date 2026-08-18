import 'package:booksy_app4b/book_details/book_details_screen.dart';
import 'package:booksy_app4b/model/book.dart';
import 'package:booksy_app4b/services/books_service.dart';
import 'package:flutter/material.dart';

//Lista de libros que se mostraron en la pantalla de inicio
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List <Book> _books= [];
  
  @override
  void initState(){
    super.initState();
    _getLastBooks(); 
  }

  void _getLastBooks() async{
    var lastBooks = await BooksService().getLastBook();
    if(!mounted) return;
    setState(() {
     _books = lastBooks; 
    });
  }

  Widget build(BuildContext context) {
    var showProgress = _books.isEmpty;
    var listLenght = showProgress ? 3 : _books.
    length +2; 
    return Container(
      margin: EdgeInsets.all(16), // Agregamos un margen alrededor de la lista
      child: ListView.builder(
        itemCount: listLenght, // Se agrega el +2 para recorrer los libros
        itemBuilder: (context, index){
          if(index == 0){
            return HeaderWidget(); // Llamamos al widget HeaderWidget
          }
          if(index == 1){
            return ListItemHeader(); // Llamamos al widget ListItemHeader
          }
          if (showProgress == true){
            return Padding(
              padding: const EdgeInsets.only(top: 100),
              child: Center(child: 
              CircularProgressIndicator()),
            );
          }
          return ListenItemBook(_books[index - 2]); // Se resta 2 al index para que no de error al recorrer la lista
        }
      ),
    );
  }
}

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect( //Recorta los bordes de una imagen
      borderRadius: BorderRadius.circular(19), // Bordes redondeados para la imagen de encabezado
      child: Image.asset('assets/images/header1.jpg')
    ); // Ubicación de la imagen en assets
  }
}

class ListItemHeader extends StatelessWidget {
  const ListItemHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container( // El conteiner se usa para aplicar diseños y estilos a otros containers
      padding: EdgeInsets.only(top: 20, bottom:10, left: 5), //El paddig se usa para aplicar espacio hacia adentro 
      child: Text('Últimos libros', style: TextStyle(fontSize: 20)), // Child representa a un hijo
    );
  }
}

//Este widget representa cada item de la lista de libros como lo son el título, autor, descripción e imagen de portada
class ListenItemBook extends StatelessWidget {
  const ListenItemBook(this.book, {super.key});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final url= book.coverUrl.trim().replaceAll('"', '');
    return Card( // Envolvemos el sizebox en una Card para darle un poco de estilo
      child: SizedBox( // Usamos SizedBox para definir el tamaño de los item entre widgets
        height: 300,
        child: InkWell(// Usamos InkWell para que al tocar el card tenga un efecto visual
          borderRadius: BorderRadius.circular(4), // Bordes redondeados para el efecto visual
          onTap: () { // onTap permite simular que realmente estamos tocando el card
            _openBookDetails(context, book); // Llamamos al método _openBookDetails para abrir la pantalla de detalles del libro
          },
          // Creamos un Row para poner la imagen y el texto uno al lado del otro
          child: Padding(
            padding: const EdgeInsets.all(8.0), // Agregamos otro padding para que no este tan pegado a los bordes del card
            child: Row(
              children: [
                Padding( // Usamos Padding para agregar espacio alrededor de la imagen
                  padding: const EdgeInsets.only(right: 10, left: 10),
                  child: url.startsWith('http') ? 
                  Image.network(url, width: 170, fit: BoxFit.cover,
                  )
                  : Image.asset(
                    book.coverUrl, 
                    width: 170, 
                    fit: BoxFit.cover,
                  ),
                ),
                Flexible(// Usamos Flexible para que el texto se adapte al espacio disponible y como ya esta definido para el column no es necesario usarlo en los demas widgets
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, // Alineamos el texto al lado izquierdo
                    children: [
                      Text(book.title, style: Theme.of(context).textTheme.titleLarge), // Llamamos a la propiedad título del libro y le damos un poco de estilo
                      SizedBox(height: 15), // Sizebox para agregar espacio entre el título y el autor
                      Text(book.autor, style: Theme.of(context).textTheme.bodyMedium), // Llamamos a la propiedad autor
                      SizedBox(height: 25), 
                      Text(book.description, maxLines: 4,// Se limita la descripción a 4 líneas con maxLines
                        overflow: TextOverflow.ellipsis, // overflow agrega "..." si la descripción es muy larga
                        style: Theme.of(context).textTheme.bodySmall
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  // Creación del método _openBookDetails para abrir la pantalla de detalles del libro
  void _openBookDetails(BuildContext context, Book book) {
    Navigator.push(
      context, 
      MaterialPageRoute(builder: (context)=> BookDetailsScreen(book)));
  }
}