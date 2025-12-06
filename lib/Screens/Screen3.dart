import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de Aceleración"),
        backgroundColor: Colors.indigo,
      ),
    
      body: formularioAceleracion(context),
    );
  }
}


final TextEditingController viController = TextEditingController();
final TextEditingController vfController = TextEditingController();
final TextEditingController tiempoController = TextEditingController();

Widget formularioAceleracion(BuildContext context) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
     
        TextField(
          controller: viController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]'))], 
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Velocidad Inicial (m/s)",
            suffixText: "m/s",
          ),
        ),

        const SizedBox(height: 15),
        
        TextField(
          controller: vfController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]'))], // Permite signo negativo
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Velocidad Final (m/s)",
            suffixText: "m/s",
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: tiempoController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))], // Solo números positivos (tiempo)
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Tiempo (s)",
            suffixText: "s",
          ),
        ),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: () => calcularAceleracion(context),
              label: const Text("Calcular Aceleración"),
              icon: const Icon(Icons.speed),
            ),
          ],
        ),
      ],
    ),
  );
}

void calcularAceleracion(BuildContext context) {
  final double? vi = double.tryParse(viController.text);
  final double? vf = double.tryParse(vfController.text);
  final double? tiempo = double.tryParse(tiempoController.text);

  String tituloResultado = "Resultado del Cálculo";
  String mensajeResultado = "";


  if (vi == null || vf == null || tiempo == null) {
    mensajeResultado = "Por favor, complete todos los campos con valores numéricos válidos.";
  } 
  
  else if (tiempo == 0) {
    tituloResultado = "Error de Cálculo";
    mensajeResultado = "Error: el tiempo debe ser mayor a 0.";
  } 
  
  else {

    final double aceleracion = (vf - vi) / tiempo;

    tituloResultado = (aceleracion > 0) ? "Aceleración Positiva" : (aceleracion < 0) ? "Desaceleración (Negativa)" : "Velocidad Constante";
  
    mensajeResultado = "La Aceleración es:\n${aceleracion.toStringAsFixed(2)} m/s²";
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