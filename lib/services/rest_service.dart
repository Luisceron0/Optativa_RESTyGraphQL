import 'package:app_graphql/models/cliente.dart';
import 'package:app_graphql/models/factura.dart';
import 'package:app_graphql/services/mock_service.dart';

class RestService {
  // ==================== CLIENTES ====================

  // GET /clientes
  static Future<List<Cliente>> getClientes() async {
    try {
      return await MockService.getClientes();
    } catch (e) {
      throw Exception('Error al obtener clientes: $e');
    }
  }

  // POST /clientes
  static Future<Cliente> crearCliente(Cliente cliente) async {
    try {
      return await MockService.crearCliente(cliente);
    } catch (e) {
      throw Exception('Error al crear cliente: $e');
    }
  }

  // GET /clientes/:id
  static Future<Cliente> getCliente(int id) async {
    try {
      return await MockService.getCliente(id);
    } catch (e) {
      throw Exception('Error al obtener cliente: $e');
    }
  }

  // PUT /clientes/:id
  static Future<Cliente> actualizarCliente(int id, Cliente cliente) async {
    try {
      return await MockService.actualizarCliente(id, cliente);
    } catch (e) {
      throw Exception('Error al actualizar cliente: $e');
    }
  }

  // DELETE /clientes/:id
  static Future<void> eliminarCliente(int id) async {
    try {
      return await MockService.eliminarCliente(id);
    } catch (e) {
      throw Exception('Error al eliminar cliente: $e');
    }
  }

  // ==================== FACTURAS ====================

  // POST /facturas
  static Future<Factura> crearFactura(Factura factura) async {
    try {
      return await MockService.crearFactura(factura);
    } catch (e) {
      throw Exception('Error al crear factura: $e');
    }
  }

  // GET /facturas?clienteId=1
  static Future<List<Factura>> getFacturas({int? clienteId}) async {
    try {
      return await MockService.getFacturas(clienteId: clienteId);
    } catch (e) {
      throw Exception('Error al obtener facturas: $e');
    }
  }

  // GET /facturas/:id
  static Future<Factura> getFactura(int id) async {
    try {
      return await MockService.getFactura(id);
    } catch (e) {
      throw Exception('Error al obtener factura: $e');
    }
  }

  // PUT /facturas/:id
  static Future<Factura> actualizarFactura(int id, Factura factura) async {
    try {
      return await MockService.actualizarFactura(id, factura);
    } catch (e) {
      throw Exception('Error al actualizar factura: $e');
    }
  }

  // DELETE /facturas/:id
  static Future<void> eliminarFactura(int id) async {
    try {
      return await MockService.eliminarFactura(id);
    } catch (e) {
      throw Exception('Error al eliminar factura: $e');
    }
  }
}
