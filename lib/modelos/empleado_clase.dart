class Empleado {
  final int id;
  final String nombre;
  final String cargo;
  final String departamento;
  final double salario;

  Empleado({
    required this.id,
    required this.nombre,
    required this.cargo,
    required this.departamento,
    required this.salario,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'cargo': cargo,
      'departamento': departamento,
      'salario': salario,
    };
  }

  factory Empleado.fromMap(Map<String, dynamic> map) {
    return Empleado(
      id: map['id'],
      nombre: map['nombre'],
      cargo: map['cargo'],
      departamento: map['departamento'],
      salario: map['salario'],
    );
  }
}