import 'package:flutter_bloc/flutter_bloc.dart';

//Clase para almacenar los Id de los libros
class BookshelfState {
  List <String> bookIds;
  BookshelfState(this.bookIds); 
}

//Se crea un evento y llamaremos una clase abstracta y se complemtenta de clases hijas para rellenar espacios en blanco
abstract class BookshelfEvent {
  const BookshelfEvent();  
}

//Se crean las clase hijas extendidad con el BookshelfEvent
//Clase para agregar un libros al estante
class AddBookToBookshelf extends BookshelfEvent{
  final String bookId;
  AddBookToBookshelf(this.bookId);
}

//Clase para remover un libro de la interfaz inicio
class RemoveBookFromBookshelf extends BookshelfEvent{
  final String bookId;

  RemoveBookFromBookshelf(this.bookId);
}

//Evento bloc para llevar acabo las acciones que estemos pidiendo
class BookshelfBoc extends Bloc<BookshelfEvent, BookshelfState> { //Uno recibe el evento seleccionado y el otro mostrara una nueva pantalla deacuerdo a lo seleccionado
  BookshelfBoc(super.initialState){ //Dentro del paquete de tipo Boc voy a agregar los eventos y el Boc escuche nuestros eventos y pueda realizar o mostrar algo al final
    
    //Evento para agregar un libro
    on<AddBookToBookshelf>((event, emit){   //la clase On se usa para agregar un evento y registrar lo que debe hacer
    // el event es para identificar el evento que llego y el emit nos mostrara el nuevo estado dentro de la pantalla de userInterces
      state.bookIds.add(event.bookId); //evento para agregar un nuevo libro al estante
      emit(BookshelfState(state.bookIds)); //se llama al emit para emitir el nuevo estado
    },);

    //Evento para remover un libro
    on<RemoveBookFromBookshelf>((event, emit){  
      state.bookIds.remove(event.bookId);
      emit(BookshelfState(state.bookIds));
    });

  }
}