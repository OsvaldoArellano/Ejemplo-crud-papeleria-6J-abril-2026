import '../modelos/empleado_clase.dart';
import '../datos/personal_datos.dart';

class GestionPersonal {
  static int _siguienteId = 1;

  static void inicializar() {
    // Cargar datos de ejemplo si es necesario
    if (PersonalDatos.cantidadEmpleados == 0) {
      PersonalDatos.cargarDatosEjemplo();
      // Actualizar el siguiente ID basado en los datos existentes
      if (PersonalDatos.empleadosDatabase.isNotEmpty) {
        _siguienteId = PersonalDatos.empleadosDatabase.keys.reduce((a, b) => a > b ? a : b) + 1;
      }
    }
  }

  static void agregarEmpleado(Empleado empleado) {
    final nuevoEmpleado = Empleado(
      id: _siguienteId,
      nombre: empleado.nombre,
      cargo: empleado.cargo,
      departamento: empleado.departamento,
      salario: empleado.salario,
    );
    PersonalDatos.setEmpleado(_siguienteId, nuevoEmpleado);
    _siguienteId++;
  }

  static List<Empleado> obtenerTodosLosEmpleados() {
    return PersonalDatos.getAllEmpleados();
  }

  static Empleado? obtenerEmpleadoPorId(int id) {
    return PersonalDatos.getEmpleado(id);
  }

  static bool actualizarEmpleado(int id, Empleado empleadoActualizado) {
    if (PersonalDatos.getEmpleado(id) != null) {
      final empleadoActualizadoConId = Empleado(
        id: id,
        nombre: empleadoActualizado.nombre,
        cargo: empleadoActualizado.cargo,
        departamento: empleadoActualizado.departamento,
        salario: empleadoActualizado.salario,
      );
      PersonalDatos.setEmpleado(id, empleadoActualizadoConId);
      return true;
    }
    return false;
  }

  static bool eliminarEmpleado(int id) {
    if (PersonalDatos.getEmpleado(id) != null) {
      PersonalDatos.removeEmpleado(id);
      return true;
    }
    return false;
  }

  static void limpiarPersonal() {
    PersonalDatos.clearEmpleados();
    _siguienteId = 1;
  }

  static int obtenerCantidadEmpleados() {
    return PersonalDatos.cantidadEmpleados;
  }
}