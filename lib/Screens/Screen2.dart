import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora de Energía Potencial"),
        backgroundColor: Colors.orange,
      ),
     
      body: formularioEPG(context),
    );
  }
}


final TextEditingController masaController = TextEditingController();
final TextEditingController alturaController = TextEditingController();


const double gravedad = 9.8; 

Widget formularioEPG(BuildContext context) {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(20.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
  
        TextField(
          controller: masaController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Masa (kg)",
            suffixText: "kg",
          ),
        ),

        const SizedBox(height: 15),

       
        TextField(
          controller: alturaController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Altura (m)",
            suffixText: "m",
          ),
        ),

        const SizedBox(height: 15),

      
        TextField(
          readOnly: true, 
          controller: TextEditingController(text: gravedad.toStringAsFixed(2)),
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Gravedad (g)",
            suffixText: "m/s²",
          ),
        ),

        const SizedBox(height: 30),

 
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.icon(
              onPressed: () => calcularEPG(context),
              label: const Text("Calcular Energía Potencial"),
              icon: const Icon(Icons.arrow_upward),
            ),
          ],
        ),
      ],
    ),
  );
}



void calcularEPG(BuildContext context) {
  final double? masa = double.tryParse(masaController.text);
  final double? altura = double.tryParse(alturaController.text);

  String tituloResultado = "Resultado del Cálculo";
  String mensajeResultado = "";

 
  if (masa == null || altura == null) {
    mensajeResultado = "Por favor, complete Masa y Altura con valores numéricos válidos.";
  } 

  else if (altura == 0) {
    tituloResultado = "En la Superficie";
    mensajeResultado = "El objeto está a nivel de referencia (Energía Potencial = 0).";
  } 

  else {

    final double energiaPotencial = masa * gravedad * altura;

 
    mensajeResultado = "La Energía Potencial Gravitatoria (EPG) es:\n${energiaPotencial.toStringAsFixed(2)} Joules (J)";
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