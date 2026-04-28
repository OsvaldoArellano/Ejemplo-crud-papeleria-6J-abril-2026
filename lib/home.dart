import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.create, color: Colors.amber),
            SizedBox(width: 10),
            Text('La Casita de Papel'),
            SizedBox(width: 10),
            Icon(Icons.edit, color: Colors.amber),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        elevation: 10,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.amber.shade100,
              Colors.red.shade50,
              Colors.blue.shade50,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tarjeta de Productos
                _buildMenuCard(
                  context: context,
                  icon: Icons.inventory_2,
                  title: 'Gestión de Productos',
                  subtitle: 'Registrar, listar y gestionar productos',
                  color: Colors.red,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) => _buildProductosMenu(context),
                    );
                  },
                ),
                const SizedBox(height: 30),
                // Tarjeta de Empleados
                _buildMenuCard(
                  context: context,
                  icon: Icons.people_alt,
                  title: 'Gestión de Empleados',
                  subtitle: 'Contratar, listar y gestionar empleados',
                  color: Colors.amber,
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) => _buildEmpleadosMenu(context),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.9),
                color.withOpacity(0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Icon(icon, size: 60, color: Colors.white),
              const SizedBox(height: 15),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductosMenu(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Menú de Productos',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          const Divider(),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.add_box, color: Colors.red, size: 32),
            title: const Text('Registrar Producto'),
            subtitle: const Text('Agregar nuevo producto al inventario'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/registro_producto');
            },
          ),
          ListTile(
            leading: const Icon(Icons.list_alt, color: Colors.blue, size: 32),
            title: const Text('Lista de Productos'),
            subtitle: const Text('Ver todos los productos registrados'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/lista_productos');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEmpleadosMenu(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Menú de Empleados',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.amber,
            ),
          ),
          const Divider(),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.person_add, color: Colors.green, size: 32),
            title: const Text('Contratar Empleado'),
            subtitle: const Text('Registrar nuevo empleado'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/contratacion_empleado');
            },
          ),
          ListTile(
            leading: const Icon(Icons.group, color: Colors.orange, size: 32),
            title: const Text('Lista de Empleados'),
            subtitle: const Text('Ver todos los empleados registrados'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/lista_empleados');
            },
          ),
        ],
      ),
    );
  }
}