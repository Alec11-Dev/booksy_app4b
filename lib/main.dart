import 'package:booksy_app4b/bookshelf/bookshelf_screen.dart';
import 'package:booksy_app4b/categories/categories_screen.dart';
import 'package:booksy_app4b/home/home_screen.dart';
import 'package:booksy_app4b/state.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application. 
  //El blocProvider no puede estar dentro del MaterialApp porque no compatible con el widget de materialApp
  @override
  Widget build(BuildContext context) {
    return BlocProvider( //Usaremos BlocProvider para pasar a disponible el bloc que creamos y activarlo
      create: (_) => BookshelfBoc(BookshelfState([])),

      child: MaterialApp(
        title: 'Biblioteca 4° B',
        debugShowCheckedModeBanner: false, // Quitar el logo de depuración
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const ButtonNavigatorWidget(),
      ),
    );
  }
}

//Creamos un widget StateFulWidget para el uso de botones
class ButtonNavigatorWidget extends StatefulWidget {
  const ButtonNavigatorWidget({super.key});

  @override
  State<ButtonNavigatorWidget> createState() => _ButtonNavigatorWidgetState();
}

class _ButtonNavigatorWidgetState extends State<ButtonNavigatorWidget> {
  //Declaramos la variable index para el uso de botones
  int _selectedIndex = 0;

  static const List<Widget> _sections = [
    //Se agrega texto para cada pantalla con un poco de estilo
    HomeScreen(),
    CategoriesScreen(),
    BookshelfScreen(),
  ];

  // Se crea el método build para el uso de los botones
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Biblioteca UTVM - Alec Dario')), //
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_library),
            label: 'Biblioteca',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_stories),
            label: 'Mi estante',
          ),
        ],

        //currentIndex indica que elemento estamos tocando
        currentIndex: _selectedIndex,
        onTap: _onItemTapped, // OnTap para la acción de tocar el botón
      ),
      body: _sections[_selectedIndex],
    );
  }

  //Creamos un método para las acciones del onTap
  void _onItemTapped(int index) {
    //Permite identificar el cambio entre botones y cambiar de pantalla
    setState(() {
      //Variable que recibe la acción del botón
      _selectedIndex = index;
    });
  }
}
