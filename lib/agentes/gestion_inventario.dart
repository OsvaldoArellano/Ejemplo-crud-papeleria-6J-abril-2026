import '../modelos/producto_clase.dart';
import '../datos/inventario_datos.dart';

class GestionInventario {
  static int _siguienteId = 1;

  static void inicializar() {
    // Cargar datos de ejemplo si es necesario
    if (InventarioDatos.cantidadProductos == 0) {
      InventarioDatos.cargarDatosEjemplo();
      // Actualizar el siguiente ID basado en los datos existentes
      if (InventarioDatos.productosDatabase.isNotEmpty) {
        _siguienteId = InventarioDatos.productosDatabase.keys.reduce((a, b) => a > b ? a : b) + 1;
      }
    }
  }

  static void agregarProducto(Producto producto) {
    final nuevoProducto = Producto(
      id: _siguienteId,
      nombre: producto.nombre,
      categoria: producto.categoria,
      descripcion: producto.descripcion,
      precio: producto.precio,
    );
    InventarioDatos.setProducto(_siguienteId, nuevoProducto);
    _siguienteId++;
  }

  static List<Producto> obtenerTodosLosProductos() {
    return InventarioDatos.getAllProductos();
  }

  static Producto? obtenerProductoPorId(int id) {
    return InventarioDatos.getProducto(id);
  }

  static bool actualizarProducto(int id, Producto productoActualizado) {
    if (InventarioDatos.getProducto(id) != null) {
      final productoActualizadoConId = Producto(
        id: id,
        nombre: productoActualizado.nombre,
        categoria: productoActualizado.categoria,
        descripcion: productoActualizado.descripcion,
        precio: productoActualizado.precio,
      );
      InventarioDatos.setProducto(id, productoActualizadoConId);
      return true;
    }
    return false;
  }

  static bool eliminarProducto(int id) {
    if (InventarioDatos.getProducto(id) != null) {
      InventarioDatos.removeProducto(id);
      return true;
    }
    return false;
  }

  static void limpiarInventario() {
    InventarioDatos.clearProductos();
    _siguienteId = 1;
  }

  static int obtenerCantidadProductos() {
    return InventarioDatos.cantidadProductos;
  }
}