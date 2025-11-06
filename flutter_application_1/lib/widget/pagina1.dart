

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/pagina2.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }
}

class Disenio extends State<Pagina1> {

  TextEditingController nombre = TextEditingController();

  void _enviar(){
    final String n = nombre.text;
    setState(() {
      if(n.isNotEmpty){
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => Pagina2(
            nombre: n,
          )));
      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: const Text('Introduzca un nombre'),
          backgroundColor: Colors.red,
        ));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina 1'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              TextField(
                controller: nombre,
                decoration: const InputDecoration(
                  labelText: 'Escribe un nombre',
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _enviar, 
                  child: const Text('Aceptar'),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}