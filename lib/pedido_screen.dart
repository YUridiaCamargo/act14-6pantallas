import 'package:flutter/material.dart';

class PantallaPedido extends StatelessWidget {
  const PantallaPedido({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2EBD3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6D2B1D),
        leading: IconButton(
          icon: const Icon(Icons.home, color: Colors.white),
          onPressed: () =>
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
        ),
        title: const Text('Mi Pedido', style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Productos de ejemplo con los nuevos botones
          _itemPedido(
            "Cupcake Oreo",
            "https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/0C2F0A07-6F08-421C-AD34-C3B4B36CA990_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg",
            "45.00",
          ),
          _itemPedido(
            "Galleta M&M",
            "https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galleta%20mym.jpg",
            "25.00",
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(30),
            child: Container(
              height: 55,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFA64D36),
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.center,
              child: const Text(
                "Finalizar compra",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemPedido(String titulo, String url, String precio) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      color: Colors.white,
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: Image.network(url, width: 50, height: 50, fit: BoxFit.cover),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "\$ $precio",
          style: const TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Botón de eliminar/restar
            IconButton(
              icon: const Icon(
                Icons.remove_circle_outline,
                color: Color(0xFFC6362C),
              ),
              onPressed: () {
                /* Lógica para restar */
              },
            ),
            const Text(
              "1",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            // Botón de agregar/sumar
            IconButton(
              icon: const Icon(Icons.add_circle_outline, color: Colors.green),
              onPressed: () {
                /* Lógica para sumar */
              },
            ),
          ],
        ),
      ),
    );
  }
}
