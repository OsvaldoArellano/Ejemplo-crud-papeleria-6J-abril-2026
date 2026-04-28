import 'package:flutter/material.dart';
import '../modelos/empleado_clase.dart';
import '../agentes/gestion_personal.dart';

class ListaEmpleadosScreen extends StatelessWidget {
  const ListaEmpleadosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.group, color: Colors.amber),
            SizedBox(width: 10),
            Text('Lista de Empleados'),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              Navigator.pushNamed(context, '/contratacion_empleado');
            },
          ),
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.amber.shade50,
              Colors.red.shade50,
            ],
          ),
        ),
        child: _buildEmpleadosLista(context),
      ),
    );
  }

  Widget _buildEmpleadosLista(BuildContext context) {
    final empleados = GestionPersonal.obtenerTodosLosEmpleados();

    if (empleados.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline,
              size: 80,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            const Text(
              'No hay empleados registrados',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, '/contratacion_empleado');
              },
              icon: const Icon(Icons.person_add),
              label: const Text('Contratar Empleado'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.red,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: empleados.length,
      itemBuilder: (context, index) {
        final empleado = empleados[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: InkWell(
            onTap: () {
              _mostrarDetallesEmpleado(context, empleado);
            },
            borderRadius: BorderRadius.circular(15),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.amber.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.amber,
                          size: 30,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              empleado.nombre,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              empleado.cargo,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.amber,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$${empleado.salario.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit,
                                    color: Colors.blue, size: 20),
                                onPressed: () {
                                  _editarEmpleado(context, empleado);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete,
                                    color: Colors.red, size: 20),
                                onPressed: () {
                                  _eliminarEmpleado(context, empleado);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Departamento: ${empleado.departamento}',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _mostrarDetallesEmpleado(BuildContext context, Empleado empleado) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.person, color: Colors.amber),
              const SizedBox(width: 10),
              Text(empleado.nombre),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cargo: ${empleado.cargo}'),
              const SizedBox(height: 8),
              Text('Departamento: ${empleado.departamento}'),
              const SizedBox(height: 8),
              Text('Salario: \$${empleado.salario.toStringAsFixed(2)}'),
              const SizedBox(height: 8),
              Text('ID: ${empleado.id}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        );
      },
    );
  }

  void _editarEmpleado(BuildContext context, Empleado empleado) {
    final nombreController = TextEditingController(text: empleado.nombre);
    final salarioController =
        TextEditingController(text: empleado.salario.toString());

    final List<String> cargos = [
      'Vendedor',
      'Cajero',
      'Gerente',
      'Supervisor',
      'Administrador',
      'Almacenista'
    ];
    String cargoSeleccionado = empleado.cargo;

    final List<String> departamentos = [
      'Ventas',
      'Administración',
      'Almacén',
      'Caja',
      'Gerencia'
    ];
    String departamentoSeleccionado = empleado.departamento;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Editar Empleado'),
              content: SizedBox(
                width: 300,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nombreController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: cargoSeleccionado,
                      decoration: const InputDecoration(
                        labelText: 'Cargo',
                        border: OutlineInputBorder(),
                      ),
                      items: cargos.map((String cargo) {
                        return DropdownMenuItem<String>(
                          value: cargo,
                          child: Text(cargo),
                        );
                      }).toList(),
                      onChanged: (String? nuevoValor) {
                        setState(() {
                          cargoSeleccionado = nuevoValor!;
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: departamentoSeleccionado,
                      decoration: const InputDecoration(
                        labelText: 'Departamento',
                        border: OutlineInputBorder(),
                      ),
                      items: departamentos.map((String departamento) {
                        return DropdownMenuItem<String>(
                          value: departamento,
                          child: Text(departamento),
                        );
                      }).toList(),
                      onChanged: (String? nuevoValor) {
                        setState(() {
                          departamentoSeleccionado = nuevoValor!;
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: salarioController,
                      decoration: const InputDecoration(
                        labelText: 'Salario',
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final empleadoActualizado = Empleado(
                      id: empleado.id,
                      nombre: nombreController.text,
                      cargo: cargoSeleccionado,
                      departamento: departamentoSeleccionado,
                      salario: double.parse(salarioController.text),
                    );
                    GestionPersonal.actualizarEmpleado(
                        empleado.id, empleadoActualizado);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Empleado actualizado exitosamente'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.red,
                  ),
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      // Recargar la página después de editar
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ListaEmpleadosScreen()),
      );
    });
  }

  void _eliminarEmpleado(BuildContext context, Empleado empleado) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar eliminación'),
          content: Text('¿Estás seguro de despedir a "${empleado.nombre}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                GestionPersonal.eliminarEmpleado(empleado.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Empleado despedido exitosamente'),
                    backgroundColor: Colors.red,
                  ),
                );
                // Recargar la página después de eliminar
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ListaEmpleadosScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Despedir'),
            ),
          ],
        );
      },
    );
  }
}