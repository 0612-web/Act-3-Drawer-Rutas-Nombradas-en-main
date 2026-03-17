import 'package:flutter/material.dart';

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8), // Fondo off-white
      appBar: AppBar(
        title: const Text(
          "COLECCIÓN",
          style: TextStyle(fontWeight: FontWeight.w300, letterSpacing: 2),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor con sombra premium y bordes curvos
            Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://raw.githubusercontent.com/0612-web/imagenes-github/refs/heads/main/productos.jfif',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  // Manejador de errores estético
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.inventory_2_outlined, size: 60, color: Colors.black12),
                  // Indicador de carga minimalista
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(child: CircularProgressIndicator(color: Colors.black, strokeWidth: 2));
                  },
                ),
              ),
            ),
            const SizedBox(height: 30),
            // Títulos de estilo editorial
            const Text(
              "NUEVA TEMPORADA",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Ver catálogo completo",
              style: TextStyle(
                fontSize: 12,
                decoration: TextDecoration.underline,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}