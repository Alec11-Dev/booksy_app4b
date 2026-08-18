import 'package:booksy_app4b/add_book/display_picture_screen.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class TakePictureScreen extends StatefulWidget {
  const TakePictureScreen({super.key});

  @override
  State<TakePictureScreen> createState() => _TakePictureScreenState();
}

class _TakePictureScreenState extends State<TakePictureScreen> {
  late CameraController _cameraController;
  Future<void> initialize() async {
    var camerasList = await availableCameras(); // Obtiene la lista de camaras disponibles en el dispositivo
    _cameraController = CameraController( // Controlador de la camara
      camerasList.first, // Selecciona la primera camara disponible
      ResolutionPreset.high, // Resolucion de la camara

    );
    return _cameraController.initialize(); // Inicializa el controlador de la camara
  }
  @override
  void dispose() {
    _cameraController.dispose(); // Libera los recursos del controlador de la camara
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text('Tomar Foto del Libro')),
      body: 
      FutureBuilder<void>(future: initialize(), builder: (context, snapshot){
        if(snapshot.hasError){
          return Center(child: Text('Ocurrió un error. Error: ${snapshot.error}'),);
        }
        if(snapshot.connectionState == ConnectionState.done){
          return Container(
            color: Colors.black,
            child: Center(child: CameraPreview(_cameraController)));
        }else{
          return const Center(child: CircularProgressIndicator());
        }
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        _takePicture(context);
      },
      child: const Icon(Icons.camera_sharp),),
    );
  }
  
  void _takePicture(BuildContext context) async {
    var image = await _cameraController.takePicture(); // Esta funcion toma la foto
    var result = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (context) => DisplayPictureScreen(imagePath: image.path)
      ),
    );
    
    if ( result != null && result.isNotEmpty) {
      Navigator.pop(context, result);
    }
  }
}
