import 'package:app_graphql/models/cliente.dart';
import 'package:app_graphql/models/factura.dart';

class MockService {
  // Datos mock para clientes
  static List<Cliente> _clientes = [
    Cliente(
      id: 1,
      nombre: 'María González',
      email: 'maria.gonzalez@email.com',
      empresa: 'Tech Solutions S.A.',
    ),
    Cliente(
      id: 2,
      nombre: 'Carlos Rodríguez',
      email: 'carlos.rodriguez@email.com',
      empresa: 'Construcciones CR Ltda.',
    ),
    Cliente(
      id: 3,
      nombre: 'Ana López',
      email: 'ana.lopez@email.com',
      empresa: 'Consultoría AL & Asociados',
    ),
    Cliente(
      id: 4,
      nombre: 'David Martínez',
      email: 'david.martinez@email.com',
      empresa: 'Industrias DM',
    ),
    Cliente(
      id: 5,
      nombre: 'Laura Hernández',
      email: 'laura.hernandez@email.com',
      empresa: 'Comercial LH E.I.R.L.',
    ),
  ];

  // Datos mock para facturas
  static List<Factura> _facturas = [
    Factura(
      id: 1,
      clienteId: 1,
      fecha: DateTime.now().subtract(Duration(days: 30)),
      montoTotal: 2500000.0,
      estado: 'pagada',
    ),
    Factura(
      id: 2,
      clienteId: 1,
      fecha: DateTime.now().subtract(Duration(days: 15)),
      montoTotal: 1800000.0,
      estado: 'pendiente',
    ),
    Factura(
      id: 3,
      clienteId: 2,
      fecha: DateTime.now().subtract(Duration(days: 45)),
      montoTotal: 3200000.0,
      estado: 'pagada',
    ),
    Factura(
      id: 4,
      clienteId: 3,
      fecha: DateTime.now().subtract(Duration(days: 7)),
      montoTotal: 950000.0,
      estado: 'pendiente',
    ),
    Factura(
      id: 5,
      clienteId: 4,
      fecha: DateTime.now().subtract(Duration(days: 60)),
      montoTotal: 4100000.0,
      estado: 'pagada',
    ),
    Factura(
      id: 6,
      clienteId: 5,
      fecha: DateTime.now().subtract(Duration(days: 20)),
      montoTotal: 1250000.0,
      estado: 'pagada',
    ),
  ];

  // ==================== CLIENTES ====================

  static Future<List<Cliente>> getClientes() async {
    // Simular delay de red
    await Future.delayed(Duration(milliseconds: 500));
    return _clientes;
  }

  static Future<List<Cliente>> getClientesConFacturas() async {
    // Simular delay de red
    await Future.delayed(Duration(milliseconds: 800));

    // Agregar facturas a cada cliente
    return _clientes.map((cliente) {
      final facturasCliente = _facturas
          .where((factura) => factura.clienteId == cliente.id)
          .toList();
      return cliente.copyWith(facturas: facturasCliente);
    }).toList();
  }

  static Future<Cliente> crearCliente(Cliente cliente) async {
    await Future.delayed(Duration(milliseconds: 300));
    final newCliente = cliente.copyWith(id: _clientes.length + 1);
    _clientes.add(newCliente);
    return newCliente;
  }

  static Future<Cliente> getCliente(int id) async {
    await Future.delayed(Duration(milliseconds: 200));
    return _clientes.firstWhere((cliente) => cliente.id == id);
  }

  static Future<Cliente> actualizarCliente(int id, Cliente cliente) async {
    await Future.delayed(Duration(milliseconds: 300));
    final index = _clientes.indexWhere((c) => c.id == id);
    if (index != -1) {
      _clientes[index] = cliente.copyWith(id: id);
      return _clientes[index];
    }
    throw Exception('Cliente no encontrado');
  }

  static Future<void> eliminarCliente(int id) async {
    await Future.delayed(Duration(milliseconds: 300));
    _clientes.removeWhere((cliente) => cliente.id == id);
  }

  // ==================== FACTURAS ====================

  static Future<List<Factura>> getFacturas({int? clienteId}) async {
    await Future.delayed(Duration(milliseconds: 400));

    if (clienteId != null) {
      return _facturas.where((factura) => factura.clienteId == clienteId).toList();
    }
    return _facturas;
  }

  static Future<Factura> getFactura(int id) async {
    await Future.delayed(Duration(milliseconds: 200));
    return _facturas.firstWhere((factura) => factura.id == id);
  }

  static Future<Factura> crearFactura(Factura factura) async {
    await Future.delayed(Duration(milliseconds: 300));
    final newFactura = factura.copyWith(id: _facturas.length + 1);
    _facturas.add(newFactura);
    return newFactura;
  }

  static Future<Factura> actualizarFactura(int id, Factura factura) async {
    await Future.delayed(Duration(milliseconds: 300));
    final index = _facturas.indexWhere((f) => f.id == id);
    if (index != -1) {
      _facturas[index] = factura.copyWith(id: id);
      return _facturas[index];
    }
    throw Exception('Factura no encontrada');
  }

  static Future<void> eliminarFactura(int id) async {
    await Future.delayed(Duration(milliseconds: 300));
    _facturas.removeWhere((factura) => factura.id == id);
  }

  // ==================== ESTADÍSTICAS ====================

  static Future<Map<String, dynamic>> getEstadisticas() async {
    await Future.delayed(Duration(milliseconds: 600));

    final totalClientes = _clientes.length;
    final totalFacturas = _facturas.length;
    final facturasPagadas = _facturas.where((f) => f.estado == 'pagada').length;
    final facturasPendientes = _facturas.where((f) => f.estado == 'pendiente').length;
    final montoTotal = _facturas.fold<double>(0, (sum, f) => sum + f.montoTotal);
    final montoPagado = _facturas
        .where((f) => f.estado == 'pagada')
        .fold<double>(0, (sum, f) => sum + f.montoTotal);
    final montoPendiente = _facturas
        .where((f) => f.estado == 'pendiente')
        .fold<double>(0, (sum, f) => sum + f.montoTotal);

    return {
      'totalClientes': totalClientes,
      'totalFacturas': totalFacturas,
      'facturasPagadas': facturasPagadas,
      'facturasPendientes': facturasPendientes,
      'montoTotal': montoTotal,
      'montoPagado': montoPagado,
      'montoPendiente': montoPendiente,
    };
  }
}
