class Producto {
  final int id;
  final String nombre;
  final String categoria;
  final String descripcion;
  final double precio;

  Producto({
    required this.id,
    required this.nombre,
    required this.categoria,
    required this.descripcion,
    required this.precio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'categoria': categoria,
      'descripcion': descripcion,
      'precio': precio,
    };
  }

  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'],
      nombre: map['nombre'],
      categoria: map['categoria'],
      descripcion: map['descripcion'],
      precio: map['precio'],
    );
  }
}