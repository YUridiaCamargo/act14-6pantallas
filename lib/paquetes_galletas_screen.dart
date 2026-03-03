import 'package:flutter/material.dart';

class PantallaPaquetesGalletas extends StatefulWidget {
  const PantallaPaquetesGalletas({super.key});

  @override
  State<PantallaPaquetesGalletas> createState() =>
      _PantallaPaquetesGalletasState();
}

class _PantallaPaquetesGalletasState extends State<PantallaPaquetesGalletas> {
  String? seleccionado;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2EBD3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D2B1D),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Paquetes Galletas",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _boton("6 Piezas Galletas"),
          const SizedBox(height: 20),
          _boton("12 Piezas Galletas"),
          const SizedBox(height: 20),
          _boton("24 Piezas Galletas"),
          const SizedBox(height: 50),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5D1711),
              minimumSize: const Size(200, 55),
            ),
            onPressed: () => Navigator.pushNamed(context, '/pedido'),
            child: const Text(
              "Continuar al Pedido",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _boton(String texto) {
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: seleccionado == texto
              ? Colors.green
              : const Color(0xFFA64D36),
          minimumSize: const Size(240, 60),
        ),
        onPressed: () => setState(() => seleccionado = texto),
        child: Text(texto, style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}
