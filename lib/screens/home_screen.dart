import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:app_graphql/controllers/cliente_controller.dart';
import 'package:app_graphql/screens/cliente_detail_screen.dart';
import 'package:app_graphql/widgets/cliente_card.dart';

class HomeScreen extends StatelessWidget {
  final ClienteController clienteController = Get.find<ClienteController>();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mini ERP - Clientes'),
        elevation: 2,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () => clienteController.fetchClientes(),
            tooltip: 'Actualizar',
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'clientes') {
                clienteController.fetchClientes();
              } else if (value == 'clientes_facturas') {
                clienteController.fetchClientesConFacturas();
              }
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'clientes',
                child: Text('Solo Clientes'),
              ),
              PopupMenuItem(
                value: 'clientes_facturas',
                child: Text('Clientes con Facturas'),
              ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => clienteController.fetchClientes(),
        child: Obx(() {
          if (clienteController.isLoading.value) {
            return Center(child: CircularProgressIndicator());
          } else if (clienteController.error.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Error: ${clienteController.error.value}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => clienteController.fetchClientes(),
                    child: Text('Reintentar'),
                  ),
                ],
              ),
            );
          } else if (clienteController.clientes.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.business, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No hay clientes disponibles',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => clienteController.fetchClientes(),
                    icon: Icon(Icons.refresh),
                    label: Text('Actualizar'),
                  ),
                ],
              ),
            );
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: clienteController.clientes.length,
              itemBuilder: (context, index) {
                final cliente = clienteController.clientes[index];
                return ClienteCard(
                  cliente: cliente,
                  onTap: () {
                    Get.to(() => ClienteDetailScreen(cliente: cliente));
                  },
                );
              },
            );
          }
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implementar navegación a pantalla de crear cliente
          Get.snackbar(
            'Próximamente',
            'Funcionalidad de crear cliente estará disponible pronto',
            snackPosition: SnackPosition.BOTTOM,
          );
        },
        child: Icon(Icons.add),
        tooltip: 'Nuevo Cliente',
      ),
    );
  }
}
