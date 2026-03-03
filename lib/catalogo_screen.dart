import 'package:flutter/material.dart';

class PantallaCatalogo extends StatelessWidget {
  final String titulo;
  final String categoria;
  const PantallaCatalogo({super.key, required this.titulo, required this.categoria});

  @override
  Widget build(BuildContext context) {
    // Listas de datos (Cupcakes con nombres corregidos de la imagen)
    final List<Map<String, String>> listaCupcakes = [
      {'nombre': 'Chocolate Intenso', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/0C2F0A07-6F08-421C-AD34-C3B4B36CA990_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg'},
      {'nombre': 'Red Velvet Especial', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/151FD419-821B-4BC9-ACF1-D0B6C148D903_L0_001-1_3_2026%2C%207_10_55%20p.m..jpg'},
      {'nombre': 'Vainilla Caramelo', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/19F6A6A9-1486-4C8B-8F2C-6741BBE92100_L0_001-1_3_2026%2C%207_10_55%20p.m..jpg'},
      {'nombre': 'Frutos del Bosque', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/4CF78194-4907-45E8-B9B2-99AC8D386056_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg'},
      {'nombre': 'Fresa Soft', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/C066015D-A458-4E5D-B2A8-3078A5E1C2D7_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg'},
      {'nombre': 'Arándano & Lavanda', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/C4633CF4-3932-47BF-8CB9-82B224EA17E6_L0_001-1_3_2026%2C%207_10_54%20p.m..jpg'},
    ];

    final List<Map<String, String>> listaGalletas = [
      {'nombre': 'Mix de Galletas', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/mixgalletas.jpg'},
      {'nombre': 'Red Velvet', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/gredvelvet.jpg'},
      {'nombre': 'Avena & Arándanos', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galletaarandanos.jpg'},
      {'nombre': 'Mantequilla', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galletamantequilla.jpg'},
      {'nombre': 'M&M Chocolate', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galleta%20mym.jpg'},
      {'nombre': 'Avena Clásica', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/galletas%20avena.webp'},
    ];

    final List<Map<String, String>> listaPasteles = [
      {'nombre': 'Red Velvet', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/tarta-red-velvet.jpg'},
      {'nombre': 'Chocolate', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/choccoo.jpg'},
      {'nombre': 'Nutella', 'url': 'https://raw.githubusercontent.com/YUridiaCamargo/imagenesp/refs/heads/main/Pastelnutella1.png'},
    ];

    List<Map<String, String>> listaFinal = (categoria == "cupcakes") ? listaCupcakes : (categoria == "galletas" ? listaGalletas : listaPasteles);

    return Scaffold(
      backgroundColor: const Color(0xFFEBE6D3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5D1711),
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: Text(titulo, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.7),
        itemCount: listaFinal.length,
        itemBuilder: (context, index) {
          final item = listaFinal[index];
          return Container(
            decoration: BoxDecoration(color: const Color(0xFFA64D36), borderRadius: BorderRadius.circular(15)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(item['url']!, height: 85, width: 120, fit: BoxFit.cover),
                ),
                const SizedBox(height: 5),
                Text(item['nombre']!, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.black)),
                InkWell(
                  onTap: () {
                    // LÓGICA CORREGIDA: Solo galletas va a paquetes. Cupcakes y Pasteles van a pedido.
                    if (categoria == "galletas") {
                      Navigator.pushNamed(context, '/paquetes_galletas');
                    } else {
                      Navigator.pushNamed(context, '/pedido');
                    }
                  },
                  child: const Text('ordenar', style: TextStyle(decoration: TextDecoration.underline, color: Colors.black, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}