class Cliente {
  final int id;
  final String nombre;
  final String email;
  final String empresa;

  Cliente({
    required this.id,
    required this.nombre,
    required this.email,
    required this.empresa,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      id: json['id'],
      nombre: json['nombre'],
      email: json['email'],
      empresa: json['empresa'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'nombre': nombre, 'email': email, 'empresa': empresa};
  }
}
