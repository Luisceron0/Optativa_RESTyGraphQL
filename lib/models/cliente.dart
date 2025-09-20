import 'package:app_graphql/models/factura.dart';

class Cliente {
  final int id;
  final String nombre;
  final String email;
  final String empresa;
  final List<Factura>? facturas;

  Cliente({
    required this.id,
    required this.nombre,
    required this.email,
    required this.empresa,
    this.facturas,
  });

  factory Cliente.fromJson(Map<String, dynamic> json) {
    return Cliente(
      id: json['id'],
      nombre: json['nombre'] ?? json['name'] ?? '',
      email: json['email'] ?? '',
      empresa: json['empresa'] ?? json['company'] ?? '',
      facturas: json['facturas'] != null
          ? (json['facturas'] as List)
              .map((factura) => Factura.fromJson(factura))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'empresa': empresa,
    };
  }

  Cliente copyWith({
    int? id,
    String? nombre,
    String? email,
    String? empresa,
    List<Factura>? facturas,
  }) {
    return Cliente(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      empresa: empresa ?? this.empresa,
      facturas: facturas ?? this.facturas,
    );
  }

  @override
  String toString() {
    return 'Cliente(id: $id, nombre: $nombre, email: $email, empresa: $empresa)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Cliente && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
