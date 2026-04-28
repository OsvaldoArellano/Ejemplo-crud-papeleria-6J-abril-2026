import 'package:flutter/material.dart';
import '../modelos/empleado_clase.dart';
import '../agentes/gestion_personal.dart';

class ContratacionEmpleadoForm extends StatefulWidget {
  const ContratacionEmpleadoForm({super.key});

  @override
  State<ContratacionEmpleadoForm> createState() =>
      _ContratacionEmpleadoFormState();
}

class _ContratacionEmpleadoFormState extends State<ContratacionEmpleadoForm> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _cargoController = TextEditingController();
  final _departamentoController = TextEditingController();
  final _salarioController = TextEditingController();

  final List<String> _cargos = [
    'Vendedor',
    'Cajero',
    'Gerente',
    'Supervisor',
    'Administrador',
    'Almacenista'
  ];
  String _cargoSeleccionado = 'Vendedor';

  final List<String> _departamentos = [
    'Ventas',
    'Administración',
    'Almacén',
    'Caja',
    'Gerencia'
  ];
  String _departamentoSeleccionado = 'Ventas';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.person_add, color: Colors.amber),
            SizedBox(width: 10),
            Text('Contratar Empleado'),
          ],
        ),
        backgroundColor: Colors.red.shade700,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.group),
            onPressed: () {
              Navigator.pushNamed(context, '/lista_empleados');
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
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    const Icon(
                      Icons.people_alt,
                      size: 60,
                      color: Colors.amber,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Nuevo Empleado',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 30),
                    TextFormField(
                      controller: _nombreController,
                      decoration: InputDecoration(
                        labelText: 'Nombre Completo',
                        prefixIcon: const Icon(Icons.person, color: Colors.amber),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese el nombre';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      value: _cargoSeleccionado,
                      decoration: InputDecoration(
                        labelText: 'Cargo',
                        prefixIcon: const Icon(Icons.work, color: Colors.amber),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      items: _cargos.map((String cargo) {
                        return DropdownMenuItem<String>(
                          value: cargo,
                          child: Text(cargo),
                        );
                      }).toList(),
                      onChanged: (String? nuevoValor) {
                        setState(() {
                          _cargoSeleccionado = nuevoValor!;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      value: _departamentoSeleccionado,
                      decoration: InputDecoration(
                        labelText: 'Departamento',
                        prefixIcon:
                            const Icon(Icons.business, color: Colors.amber),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      items: _departamentos.map((String departamento) {
                        return DropdownMenuItem<String>(
                          value: departamento,
                          child: Text(departamento),
                        );
                      }).toList(),
                      onChanged: (String? nuevoValor) {
                        setState(() {
                          _departamentoSeleccionado = nuevoValor!;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _salarioController,
                      decoration: InputDecoration(
                        labelText: 'Salario',
                        prefixIcon: const Icon(Icons.attach_money,
                            color: Colors.amber),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Por favor ingrese el salario';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Por favor ingrese un número válido';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: _guardarEmpleado,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Contratar Empleado',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/home');
                      },
                      child: const Text('Volver al Inicio'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _guardarEmpleado() {
    if (_formKey.currentState!.validate()) {
      final nuevoEmpleado = Empleado(
        id: 0, // El ID se asignará automáticamente
        nombre: _nombreController.text,
        cargo: _cargoSeleccionado,
        departamento: _departamentoSeleccionado,
        salario: double.parse(_salarioController.text),
      );

      GestionPersonal.agregarEmpleado(nuevoEmpleado);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Empleado contratado exitosamente'),
          backgroundColor: Colors.green,
        ),
      );

      _limpiarFormulario();
    }
  }

  void _limpiarFormulario() {
    _nombreController.clear();
    _cargoSeleccionado = 'Vendedor';
    _departamentoSeleccionado = 'Ventas';
    _salarioController.clear();
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _cargoController.dispose();
    _departamentoController.dispose();
    _salarioController.dispose();
    super.dispose();
  }
}