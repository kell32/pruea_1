import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Necesario para TextInputFormatter

class Pantalla1 extends StatelessWidget {
  const Pantalla1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de Gotas/min"), 
        backgroundColor: Colors.blueAccent,
      ),
      body: formulario(context),
    );
  }
}


final TextEditingController volumenController = TextEditingController();
final TextEditingController tiempoController = TextEditingController();
final TextEditingController factorController = TextEditingController();

Widget formulario(BuildContext context) {
 
  return SingleChildScrollView( 
    padding: const EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, 
      children: [
      
        TextField(
          controller: volumenController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Volumen a infundir (mL)",
            suffixText: "mL",
          ),
        ),

        const SizedBox(height: 15),

   
        TextField(
          controller: tiempoController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Tiempo (horas)",
            suffixText: "horas",
          ),
        ),

        const SizedBox(height: 15),

       
        TextField(
          controller: factorController,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly], // Solo números enteros
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Factor de Goteo (ej: 20)",
            suffixText: "gotas/mL",
          ),
        ),

        const SizedBox(height: 30),

        // Botón Calcular (alineado al centro en este contexto)
        Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centra el botón
          children: [
            FilledButton.icon(
              onPressed: () => calcular(context),
              label: const Text("Calcular Gotas/min"),
              icon: const Icon(Icons.calculate),
            ),
          ],
        ),
      ],
    ),
  );
}


void calcular(BuildContext context) {
  final double? volumen = double.tryParse(volumenController.text);
  final double? tiempo = double.tryParse(tiempoController.text);
  final double? factor = double.tryParse(factorController.text);

  String tituloResultado = "Error de Entrada";
  String mensajeResultado = "";

  if (volumen == null || tiempo == null || factor == null) {
    mensajeResultado = "Por favor, complete todos los campos con valores numéricos válidos.";
  } 

  else if (tiempo == 0) {
    mensajeResultado = "Error: el tiempo debe ser mayor a 0.";
  } 

  else {

    final double resultadoGPM = (volumen * factor) / (tiempo * 60);

    tituloResultado = "Resultado del Cálculo";
    
    mensajeResultado = "Se requieren:\n${resultadoGPM.toStringAsFixed(2)} Gotas por minuto (GPM)";
  }

 
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(tituloResultado),
        content: Text(mensajeResultado),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Aceptar'),
          ),
        ],
      );
    },
  );
}