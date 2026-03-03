import 'package:flutter/material.dart';
import 'productos_screen.dart';
import 'catalogo_screen.dart';
import 'paquetes_galletas_screen.dart';
import 'pedido_screen.dart';

void main() {
  runApp(const PasteleriaApp());
}

class PasteleriaApp extends StatelessWidget {
  const PasteleriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pastelería Profesional',
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaProductos(),
        '/pasteles': (context) =>
            const PantallaCatalogo(titulo: "Pasteles", categoria: "pasteles"),
        '/galletas': (context) =>
            const PantallaCatalogo(titulo: "Galletas", categoria: "galletas"),
        '/cupcakes': (context) =>
            const PantallaCatalogo(titulo: "Cup Cakes", categoria: "cupcakes"),
        '/paquetes_galletas': (context) => const PantallaPaquetesGalletas(),
        '/pedido': (context) => const PantallaPedido(),
      },
    );
  }
}
