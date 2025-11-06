

import 'package:flutter/material.dart';

class Pagina2 extends StatefulWidget {
  final String nombre;
  const Pagina2({super.key, required this.nombre});

  @override
  State<StatefulWidget> createState(){
    return Clase();
  }
}

class Clase extends State<Pagina2> {

  late String dato;

  void initState(){
    super.initState();
    dato = widget.nombre;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina 2'),
      ),
      body: Center(
        child: Text("EL nombre es $dato"),
      ),
    );
  }
}