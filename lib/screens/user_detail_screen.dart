import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_graphql/models/cliente.dart';
import 'package:app_graphql/models/factura.dart';
import 'package:app_graphql/controllers/factura_controller.dart';
import 'package:app_graphql/widgets/factura_card.dart';

class ClienteDetailScreen extends StatefulWidget {
  final Cliente cliente;

  const ClienteDetailScreen({super.key, required this.cliente});

  @override
  State<ClienteDetailScreen> createState() => _ClienteDetailScreenState();
}

class _ClienteDetailScreenState extends State<ClienteDetailScreen> {
  final FacturaController facturaController = Get.find<FacturaController>();
  List<Factura> facturas = [];

  @override
  void initState() {
    super.initState();
    _loadFacturas();
  }

  Future<void> _loadFacturas() async {
    await facturaController.fetchFacturas(clienteId: widget.cliente.id);
    setState(() {
      facturas = facturaController.facturas;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalles del Cliente'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _loadFacturas,
            tooltip: 'Actualizar Facturas',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Información del cliente
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue.shade100,
                child: Text(
                  widget.cliente.nombre.substring(0, 1).toUpperCase(),
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Center(
              child: Text(
                widget.cliente.nombre,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 24),

            // Detalles del cliente
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow('ID', '${widget.cliente.id}'),
                    Divider(),
                    _buildDetailRow('Nombre', widget.cliente.nombre),
                    Divider(),
                    _buildDetailRow('Email', widget.cliente.email),
                    Divider(),
                    _buildDetailRow('Empresa', widget.cliente.empresa),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Facturas del cliente
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Facturas (${facturas.length})',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Implementar navegación a formulario de nueva factura
                    Get.snackbar(
                      'Próximamente',
                      'Funcionalidad de crear factura estará disponible pronto',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                  icon: Icon(Icons.add),
                  label: Text('Nueva Factura'),
                ),
              ],
            ),

            SizedBox(height: 16),

            // Lista de facturas
            if (facturaController.isLoading.value)
              Center(child: CircularProgressIndicator())
            else if (facturaController.error.value.isNotEmpty)
              Card(
                color: Colors.red.shade50,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Icon(Icons.error, color: Colors.red),
                      SizedBox(height: 8),
                      Text(
                        'Error al cargar facturas',
                        style: TextStyle(color: Colors.red),
                      ),
                      Text(
                        facturaController.error.value,
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              )
            else if (facturas.isEmpty)
              Card(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Icon(Icons.receipt_long, size: 64, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'No hay facturas para este cliente',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: facturas.length,
                itemBuilder: (context, index) {
                  final factura = facturas[index];
                  return FacturaCard(factura: factura);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: Colors.grey)),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
