import 'package:app_graphql/models/cliente.dart';
import 'package:app_graphql/services/mock_service.dart';

class ClienteService {
  Future<List<Cliente>> getClientes() async {
    try {
      return await MockService.getClientes();
    } catch (e) {
      throw Exception('Error fetching clientes: $e');
    }
  }

  Future<List<Cliente>> getClientesConFacturas() async {
    try {
      return await MockService.getClientesConFacturas();
    } catch (e) {
      throw Exception('Error fetching clientes con facturas: $e');
    }
  }

  Future<Cliente> crearCliente(Cliente cliente) async {
    try {
      return await MockService.crearCliente(cliente);
    } catch (e) {
      throw Exception('Error creando cliente: $e');
    }
  }

  Future<Cliente> getCliente(int id) async {
    try {
      return await MockService.getCliente(id);
    } catch (e) {
      throw Exception('Error obteniendo cliente: $e');
    }
  }

  Future<Cliente> actualizarCliente(int id, Cliente cliente) async {
    try {
      return await MockService.actualizarCliente(id, cliente);
    } catch (e) {
      throw Exception('Error actualizando cliente: $e');
    }
  }

  Future<void> eliminarCliente(int id) async {
    try {
      return await MockService.eliminarCliente(id);
    } catch (e) {
      throw Exception('Error eliminando cliente: $e');
    }
  }
}
