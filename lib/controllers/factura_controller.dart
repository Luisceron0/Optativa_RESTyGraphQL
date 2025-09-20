import 'package:get/get.dart';

import 'package:app_graphql/models/factura.dart';
import 'package:app_graphql/services/factura_service.dart';
import 'package:app_graphql/services/rest_service.dart';

class FacturaController extends GetxController {
  final FacturaService _facturaService = FacturaService();

  final RxList<Factura> facturas = <Factura>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> fetchFacturas({int? clienteId}) async {
    isLoading.value = true;
    error.value = '';

    try {
      final result = await _facturaService.getFacturas(clienteId: clienteId);
      facturas.value = result;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
    }
  }

  Future<Factura?> getFactura(int id) async {
    try {
      final factura = await _facturaService.getFactura(id);
      return factura;
    } catch (e) {
      error.value = e.toString();
      return null;
    }
  }

  // Métodos para operaciones CRUD con REST
  Future<Factura?> crearFactura(Factura factura) async {
    try {
      final nuevaFactura = await RestService.crearFactura(factura);
      // Actualizar la lista local
      facturas.add(nuevaFactura);
      return nuevaFactura;
    } catch (e) {
      error.value = e.toString();
      return null;
    }
  }

  Future<Factura?> actualizarFactura(int id, Factura factura) async {
    try {
      final facturaActualizada = await RestService.actualizarFactura(id, factura);
      // Actualizar la lista local
      final index = facturas.indexWhere((f) => f.id == id);
      if (index != -1) {
        facturas[index] = facturaActualizada;
      }
      return facturaActualizada;
    } catch (e) {
      error.value = e.toString();
      return null;
    }
  }

  Future<bool> eliminarFactura(int id) async {
    try {
      await RestService.eliminarFactura(id);
      // Actualizar la lista local
      facturas.removeWhere((f) => f.id == id);
      return true;
    } catch (e) {
      error.value = e.toString();
      return false;
    }
  }
}
