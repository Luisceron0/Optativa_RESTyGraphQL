class Factura {
  final int id;
  final int clienteId;
  final DateTime fecha;
  final double montoTotal;
  final String estado; // 'pendiente', 'pagada'

  Factura({
    required this.id,
    required this.clienteId,
    required this.fecha,
    required this.montoTotal,
    required this.estado,
  });

  factory Factura.fromJson(Map<String, dynamic> json) {
    return Factura(
      id: json['id'],
      clienteId: json['clienteId'],
      fecha: DateTime.parse(json['fecha']),
      montoTotal: json['montoTotal'].toDouble(),
      estado: json['estado'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clienteId': clienteId,
      'fecha': fecha.toIso8601String(),
      'montoTotal': montoTotal,
      'estado': estado,
    };
  }

  Factura copyWith({
    int? id,
    int? clienteId,
    DateTime? fecha,
    double? montoTotal,
    String? estado,
  }) {
    return Factura(
      id: id ?? this.id,
      clienteId: clienteId ?? this.clienteId,
      fecha: fecha ?? this.fecha,
      montoTotal: montoTotal ?? this.montoTotal,
      estado: estado ?? this.estado,
    );
  }

  @override
  String toString() {
    return 'Factura(id: $id, clienteId: $clienteId, montoTotal: $montoTotal, estado: $estado)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Factura && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
