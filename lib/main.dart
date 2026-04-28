import 'package:flutter/material.dart';
import 'login.dart';
import 'home.dart';
import 'productos/registro_form.dart';
import 'productos/lista_productos.dart';
import 'empleados/contratacion_form.dart';
import 'empleados/lista_empleados.dart';
import 'agentes/gestion_inventario.dart';
import 'agentes/gestion_personal.dart';

void main() {
  // Inicializar los agentes con datos de ejemplo
  GestionInventario.inicializar();
  GestionPersonal.inicializar();
  
  runApp(const MiPapeleriaApp());
}

class MiPapeleriaApp extends StatelessWidget {
  const MiPapeleriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'La Casita de Papel',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/registro_producto': (context) => const RegistroProductoForm(),
        '/lista_productos': (context) => const ListaProductosScreen(),
        '/contratacion_empleado': (context) => const ContratacionEmpleadoForm(),
        '/lista_empleados': (context) => const ListaEmpleadosScreen(),
      },
      theme: ThemeData(
        primarySwatch: Colors.red,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );
  }
}