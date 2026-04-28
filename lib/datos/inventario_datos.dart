import '../modelos/producto_clase.dart';

class InventarioDatos {
  // Diccionario de productos gestionado por el agente gestion_inventario.dart
  // Este archivo sirve como capa de datos centralizada
  static final Map<int, Producto> _productosDatabase = {};

  static Map<int, Producto> get productosDatabase => _productosDatabase;

  static void setProducto(int id, Producto producto) {
    _productosDatabase[id] = producto;
  }

  static void removeProducto(int id) {
    _productosDatabase.remove(id);
  }

  static void clearProductos() {
    _productosDatabase.clear();
  }

  static List<Producto> getAllProductos() {
    return _productosDatabase.values.toList();
  }

  static Producto? getProducto(int id) {
    return _productosDatabase[id];
  }

  static int get cantidadProductos => _productosDatabase.length;

  // Método para guardar datos de ejemplo
  static void cargarDatosEjemplo() {
    if (_productosDatabase.isEmpty) {
      final productoEjemplo = Producto(
        id: 1,
        nombre: 'Cuaderno Profesional',
        categoria: 'Cuadernos',
        descripcion: 'Cuaderno universitario de 100 hojas rayadas',
        precio: 45.50,
      );
      _productosDatabase[1] = productoEjemplo;
    }
  }
}