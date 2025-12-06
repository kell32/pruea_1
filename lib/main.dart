import 'package:flutter/material.dart';
// **IMPORTACIONES ORIGINALES (Asegúrate de que estas pantallas existan)**
import 'package:prueba_1/Screens/Screen1.dart';
import 'package:prueba_1/Screens/Screen2.dart';
import 'package:prueba_1/Screens/Screen3.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Cuerpo(),
    );
  }
}

// -------------------------------------------------------------
// FUNCIÓN PARA MOSTRAR EL MODAL DE INFORMACIÓN
// Se define a nivel superior para ser llamada directamente, manteniendo la estructura.
// -------------------------------------------------------------

void mostrarInfoModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.person, color: Colors.deepPurple),
            SizedBox(width: 8),
            Text('Información Personal'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('**Nombre:** Kelly Chaguaro', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('**Docente:** Ing. Julio Rosero'),
            Text('**Carrera:** Desarrollo de Software'),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Cierra el modal
            },
            child: const Text('Cerrar'),
          ),
        ],
      );
    },
  );
}

// -------------------------------------------------------------
// CLASE CUERPO (Estructura Original)
// -------------------------------------------------------------

class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PRUEBA 1"),
        actions: [
          // **BOTÓN MODIFICADO PARA DESPLEGAR EL MODAL**
          IconButton(
            onPressed: () => mostrarInfoModal(context), // Llama a la función del modal
            icon: const Icon(Icons.info_outline), // Usamos un icono de información
            tooltip: 'Ver datos',
          ),
        ],
      ),
      body: botones(context),
    );
  }
}

// -------------------------------------------------------------
// WIDGET BOTONES (Estructura Original)
// -------------------------------------------------------------

Widget botones(context) {
  return Column(
    children: [
      // Botón 1: Navegación a Pantalla1
      ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Pantalla1()),
        ),
        child: const Text("Pantalla 1"),
      ),

      // Botón 2: Navegación a Pantalla2
      ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Pantalla2()),
        ),
        child: const Text("Pantalla 2"),
      ),

      // Botón 3: Navegación a Pantalla3
      ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Pantalla3()),
        ),
        child: const Text("Pantalla 3"),
      ),
      
      const SizedBox(height: 20), // Espacio entre botones e imagen

      // Imagen
      Image.network(
        "https://images.pexels.com/photos/3052361/pexels-photo-3052361.jpeg",
        width: 300,
        height: 300,
      ),
    ],
  );
}