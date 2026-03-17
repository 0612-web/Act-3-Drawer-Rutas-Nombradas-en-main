import 'package:flutter/material.dart';
// Importaciones de tus archivos externos
import 'LasPaginas/productos.dart';
import 'LasPaginas/empleados.dart';
import 'LasPaginas/pedidos.dart';
import 'LasPaginas/contacto.dart';

void main() => runApp(const ZaraApp());

class ZaraApp extends StatelessWidget {
  const ZaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        scaffoldBackgroundColor: const Color(0xFFF8F8F8), // Gris muy claro de fondo
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/productos': (context) => const ProductosPage(),
        '/empleados': (context) => const EmpleadosPage(),
        '/pedidos': (context) => const PedidosPage(),
        '/contacto': (context) => const ContactoPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "ZARA", 
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 4)
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          children: <Widget>[
            // Encabezado Personalizado
            UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              decoration: const BoxDecoration(
                color: Colors.black,
                image: DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1441986300917-64674bd600d8?q=80&w=1000'), // Fondo elegante
                  fit: BoxFit.cover,
                  opacity: 0.4,
                ),
              ),
              currentAccountPicture: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const CircleAvatar(
                  backgroundImage: NetworkImage('https://raw.githubusercontent.com/0612-web/imagenes-github/refs/heads/main/logo.png'),
                ),
              ),
              accountName: const Text("ZARA RETAIL", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              accountEmail: const Text("vania.s8208@gmail.com\nLomalinda 427, 656 392 4415", style: TextStyle(fontSize: 12)),
            ),
            
            // Cuerpo del Drawer con espaciado
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                children: [
                  _buildDrawerItem(Icons.inventory_2_outlined, "Productos", context, '/productos'),
                  _buildDrawerItem(Icons.badge_outlined, "Empleados", context, '/empleados'),
                  _buildDrawerItem(Icons.local_shipping_outlined, "Pedidos", context, '/pedidos'),
                  _buildDrawerItem(Icons.alternate_email_outlined, "Contacto", context, '/contacto'),
                  
                  const Divider(height: 40, thickness: 1),
                  
                 
                ],
              ),
            ),
            
            // Pie del Drawer
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("v1.0.2 - 2026", style: TextStyle(color: Colors.grey, fontSize: 12)),
            )
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.store_mall_directory_outlined, size: 80, color: Colors.black12),
            const SizedBox(height: 20),
            Text(
              "Panel de Administración", 
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16, letterSpacing: 1.5)
            ),
          ],
        ),
      ),
    );
  }

  // Helper para crear items del Drawer más bonitos
  Widget _buildDrawerItem(IconData icon, String title, BuildContext context, String? route) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.black87),
        title: Text(
          title, 
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)
        ),
        trailing: const Icon(Icons.chevron_right, size: 18, color: Colors.black26),
        onTap: () {
          if (route != null) {
            Navigator.pop(context); // Cierra el drawer
            Navigator.pushNamed(context, route);
          }
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        hoverColor: Colors.black12,
      ),
    );
  }
}