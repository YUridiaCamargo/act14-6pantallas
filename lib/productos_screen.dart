import 'package:flutter/material.dart';

class PantallaProductos extends StatelessWidget {
  const PantallaProductos({super.key});

  @override
  Widget build(BuildContext context) {
    const Color rojoBotones = Color(0xFFC6362C); 
    return Scaffold(
      backgroundColor: const Color(0xFFEBE6D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5D1711),
        title: const Text("Productos", style: TextStyle(color: Colors.white, fontSize: 28)),
        centerTitle: true,
        actions: [
          const Icon(Icons.person, color: Colors.white, size: 30),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white, size: 30),
            onPressed: () => Navigator.pushNamed(context, '/pedido'),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _botonMenu(context, "PASTELES", rojoBotones, '/pasteles'),
              const SizedBox(height: 20),
              _botonMenu(context, "CUP CAKES", rojoBotones, '/cupcakes'),
              const SizedBox(height: 20),
              _botonMenu(context, "GALLETAS", rojoBotones, '/galletas'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _botonMenu(BuildContext context, String texto, Color color, String ruta) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, ruta),
      child: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
        alignment: Alignment.center,
        child: Text(texto, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }
}