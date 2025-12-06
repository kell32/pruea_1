import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text("Pantalla2 "),),
       body:formulario(context),
    );
  }
}

Widget formulario(context){
 TextEditingController altura= TextEditingController();
 TextEditingController masa = TextEditingController();

 return Column(
  children: [
    TextField(
        controller: altura,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("altura"),
        ),
      ),

    Text(""),

    TextField(
        controller: masa,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          label: Text("masa"),
        ),
      ),
      Text(""),


       Row(
        children: [ //tratar de alinear 
          FilledButton.icon(onPressed: ()=>calcular( masa, double.parse(altura.text), context), 
          label:Text("Calcular"),
          icon: Icon(Icons.monitor_weight),),
          
        ],
      ),
       
  ],

 );

}

void calcular( m, double  altura, context){
  double masa =double.parse(m.text);
  double gravedad= 9.8;
  double pgs= masa*altura*gravedad;

    showDialog(context: context, builder: (context) {
     return AlertDialog(
     title: Text("Respuesta"),
     content: Text("el peso es : ${pgs}"),
     );
   },);



}