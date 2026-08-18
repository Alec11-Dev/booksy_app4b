import 'package:booksy_app4b/model/book_category.dart';
import 'package:booksy_app4b/utils.dart';
import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BookCategoriesGrid();
  }
}

class BookCategoriesGrid extends StatelessWidget {
  const BookCategoriesGrid({super.key});
  final List<BookCategory> _categories = const[ // Se crea un lista para mostrar las categorias de los libros
    BookCategory(1, 'Ciencia ficción', "#2DC464"),
    BookCategory(2, 'Terror', "#B82214"),
    BookCategory(3, 'Drama', "#EDE51C"),
    BookCategory(4, 'Suspenso', "#075294"),
    BookCategory(5, 'Romance', "#DE1832")
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: GridView.builder( //Crea el widget en tiempo real a comparación de otros widgets
        itemCount: _categories.length, // Cuenta el numero de items
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),  
        itemBuilder: (context, index){//Construir en tiempo real el widgst
          return TileCategory(_categories[index]);
        }, 
      ),
    );
  }
}

class TileCategory extends StatelessWidget {
  final BookCategory _category;
  const TileCategory(this._category, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: () {
          _navigateToBookWithCategory();  // Navegación entre categorias
        },
        child: Container(
          alignment: AlignmentDirectional.center,
          decoration: BoxDecoration(
            color: hexToColor(_category.colorBg),
          borderRadius: BorderRadius.circular(4)),
          
          child: Text(_category.name, 
          style: Theme.of(context).textTheme.bodyLarge,
          textAlign: TextAlign.center,),
        ),
      ));
  }

  void _navigateToBookWithCategory(){
  //TOD Navegar a pantalla de libros con categoria
}
}