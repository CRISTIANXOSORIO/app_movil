

import 'package:counterapp/config/theme/app_theme.dart';
import 'package:counterapp/presentation/screen/home_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}
//stl
class MyApp extends StatefulWidget {
  
    const MyApp({super.key});

    @override
    State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inicio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme(selectedColor: 1).theme(),// aqui selecciono el color que quiero usar de la lista de colores
      home: Homescreen()
    );
  }
}


