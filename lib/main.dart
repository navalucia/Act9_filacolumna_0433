import 'package:flutter/material.dart';

void main() => runApp(const AppCafeteria());

class AppCafeteria extends StatelessWidget {
  const AppCafeteria({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cafeteria',
      home: PostresFilaColumna(),
    );
  }
}

class PostresFilaColumna extends StatelessWidget {
  const PostresFilaColumna({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "cafeteria 23 casi 24 nava",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFD2B48C), // Café bajito
        actions: const [
          Icon(Icons.coffee, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.shopping_cart, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.favorite, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.coffee_maker, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // FILA 1
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: _crearContenedorPostre(Colors.orange[100]!,
                        "Pay de\nCalabaza", Icons.bakery_dining),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _crearContenedorPostre(Colors.yellow[100]!,
                        "Cheesecake\nLimón", Icons.cake),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // FILA 2
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: _crearContenedorPostre(
                        Colors.pink[100]!, "Red\nVelvet", Icons.favorite),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _crearContenedorPostre(
                        Colors.green[100]!, "Pastel de\nMatcha", Icons.eco),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // FILA 3
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: _crearContenedorPostre(Colors.blue[100]!,
                        "Gelatina\nArándano", Icons.opacity),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _crearContenedorPostre(
                        Colors.red[100]!, "Tarta de\nFresa", Icons.pie_chart),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget mejorado que ahora acepta un IconData
  Widget _crearContenedorPostre(
      Color color, String nombrePostre, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 40,
            color: Colors.black54,
          ),
          const SizedBox(height: 10),
          Text(
            nombrePostre,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
              fontFamily: 'serif',
            ),
          ),
        ],
      ),
    );
  }
}