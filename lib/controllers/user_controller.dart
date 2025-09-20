import 'package:get/get.dart';

import 'package:app_graphql/models/cliente.dart';
import 'package:app_graphql/services/cliente_service.dart';

class ClienteController extends GetxController {
  final ClienteService _clienteService = ClienteService();

  final RxList<Cliente> clientes = <Cliente>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchClientes();
  }

  Future<void> fetchClientes() async {
    isLoading.value = true;
    error.value = '';

    try {
      final result = await _clienteService.getClientes();
      clientes.value = result;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
    }
  }

  Future<void> fetchClientesConFacturas() async {
    isLoading.value = true;
    error.value = '';

    try {
      final result = await _clienteService.getClientesConFacturas();
      clientes.value = result;
      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      error.value = e.toString();
    }
  }
}
