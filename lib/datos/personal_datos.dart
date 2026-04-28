import '../modelos/empleado_clase.dart';

class PersonalDatos {
  // Diccionario de empleados gestionado por el agente gestion_personal.dart
  // Este archivo sirve como capa de datos centralizada
  static final Map<int, Empleado> _empleadosDatabase = {};

  static Map<int, Empleado> get empleadosDatabase => _empleadosDatabase;

  static void setEmpleado(int id, Empleado empleado) {
    _empleadosDatabase[id] = empleado;
  }

  static void removeEmpleado(int id) {
    _empleadosDatabase.remove(id);
  }

  static void clearEmpleados() {
    _empleadosDatabase.clear();
  }

  static List<Empleado> getAllEmpleados() {
    return _empleadosDatabase.values.toList();
  }

  static Empleado? getEmpleado(int id) {
    return _empleadosDatabase[id];
  }

  static int get cantidadEmpleados => _empleadosDatabase.length;

  // Método para guardar datos de ejemplo
  static void cargarDatosEjemplo() {
    if (_empleadosDatabase.isEmpty) {
      final empleadoEjemplo = Empleado(
        id: 1,
        nombre: 'Ana García',
        cargo: 'Vendedora',
        departamento: 'Ventas',
        salario: 15000.00,
      );
      _empleadosDatabase[1] = empleadoEjemplo;
    }
  }
}