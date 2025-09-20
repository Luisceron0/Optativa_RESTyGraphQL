import 'package:app_graphql/models/factura.dart';
import 'package:app_graphql/services/mock_service.dart';

class FacturaService {
  Future<List<Factura>> getFacturas({int? clienteId}) async {
    try {
      return await MockService.getFacturas(clienteId: clienteId);
    } catch (e) {
      throw Exception('Error fetching facturas: $e');
    }
  }

  Future<Factura> getFactura(int id) async {
    try {
      return await MockService.getFactura(id);
    } catch (e) {
      throw Exception('Error fetching factura: $e');
    }
  }

  Future<Factura> crearFactura(Factura factura) async {
    try {
      return await MockService.crearFactura(factura);
    } catch (e) {
      throw Exception('Error creando factura: $e');
    }
  }

  Future<Factura> actualizarFactura(int id, Factura factura) async {
    try {
      return await MockService.actualizarFactura(id, factura);
    } catch (e) {
      throw Exception('Error actualizando factura: $e');
    }
  }

  Future<void> eliminarFactura(int id) async {
    try {
      return await MockService.eliminarFactura(id);
    } catch (e) {
      throw Exception('Error eliminando factura: $e');
    }
  }
}
