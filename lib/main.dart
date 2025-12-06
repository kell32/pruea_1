import 'package:flutter/material.dart';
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
    );
  }
}


void mostrarInfoModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.person, color: Colors.blue),
            SizedBox(width: 8),
            Text('Información del Estudiante'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Nombre:Kelly Chaguaro', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Docente:Ing.Julio Rosero'),
            Text('Carrera:Desarrollo de Software'),
            Text('Fecha: 06/12/2025'),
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



class Cuerpo extends StatelessWidget {
  const Cuerpo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pantalla Principal"),
        actions: [
          IconButton(
            onPressed: () => mostrarInfoModal(context), 
            icon: const Icon(Icons.info_outline), 
            tooltip: 'Ver datos del estudiante',
          ),
        ],
      ),
      body: botones(context),
    );
  }
}



Widget botones(context) {
  return Column(
    children: [
     
      FilledButton(onPressed: () => irventana1(context), child: const Text("Pantalla 1")),

      TextButton(onPressed: () => irVentana2(context), child: const Text("Pantalla 2")),

      ElevatedButton(
          onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Pantalla3(), // Asumiendo que Pantalla3 existe
                ),
              ),
          child: const Text("Pantalla 3")),
 
      OutlinedButton(onPressed: () => irventana4(context), child: const Text("Pantalla 4")),
    ],
  );
}

// Funciones de navegación (asumiendo que las Screens ya están definidas)

void irventana1(BuildContext context) {
  // Navigator.push(context, MaterialPageRoute(builder: (context) => Pantalla1())); // Descomenta si tienes Pantalla1
  ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navegando a Pantalla 1')),
    );
}

void irVentana2(context) {
  // Asumiendo que Pantalla2 está definida y accesible
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => Pantalla2(), 
    ),
  );
}

void irventana4(BuildContext context) {
  // Lógica de navegación para Pantalla 4
  ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navegando a Pantalla 4')),
    );
}

// Nota: La función irventana3 no se usa en el widget botones, pero se mantiene si es necesaria.
void irventana3(BuildContext context) {
  // Lógica de navegación de Pantalla 3
}