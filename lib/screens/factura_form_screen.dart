import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:app_graphql/models/factura.dart';
import 'package:app_graphql/models/cliente.dart';
import 'package:app_graphql/controllers/factura_controller.dart';

class FacturaFormScreen extends StatefulWidget {
  final Cliente cliente;
  final Factura? factura; // Si es null, es para crear nueva factura

  const FacturaFormScreen({
    super.key,
    required this.cliente,
    this.factura,
  });

  @override
  State<FacturaFormScreen> createState() => _FacturaFormScreenState();
}

class _FacturaFormScreenState extends State<FacturaFormScreen> {
  final FacturaController facturaController = Get.find<FacturaController>();

  final _formKey = GlobalKey<FormState>();
  final _montoController = TextEditingController();
  final _fechaController = TextEditingController();

  String _estado = 'pendiente';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.factura != null) {
      // Modo edición
      _montoController.text = widget.factura!.montoTotal.toString();
      _fechaController.text = widget.factura!.fecha.toString().split(' ')[0];
      _estado = widget.factura!.estado;
    } else {
      // Modo creación - fecha actual
      _fechaController.text = DateTime.now().toString().split(' ')[0];
    }
  }

  @override
  void dispose() {
    _montoController.dispose();
    _fechaController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _fechaController.text = picked.toString().split(' ')[0];
      });
    }
  }

  Future<void> _guardarFactura() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final factura = Factura(
        id: widget.factura?.id ?? DateTime.now().millisecondsSinceEpoch,
        clienteId: widget.cliente.id,
        fecha: DateTime.parse(_fechaController.text),
        montoTotal: double.parse(_montoController.text),
        estado: _estado,
      );

      if (widget.factura == null) {
        // Crear nueva factura
        final nuevaFactura = await facturaController.crearFactura(factura);
        if (nuevaFactura != null) {
          Get.snackbar(
            'Éxito',
            'Factura creada correctamente',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.back(result: nuevaFactura);
        }
      } else {
        // Actualizar factura existente
        final facturaActualizada = await facturaController.actualizarFactura(
          widget.factura!.id,
          factura,
        );
        if (facturaActualizada != null) {
          Get.snackbar(
            'Éxito',
            'Factura actualizada correctamente',
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
          Get.back(result: facturaActualizada);
        }
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Error al guardar la factura: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.factura == null ? 'Nueva Factura' : 'Editar Factura'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Información del cliente
              Card(
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cliente',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8),
                      Text(widget.cliente.nombre),
                      Text(widget.cliente.empresa),
                      Text(widget.cliente.email),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24),

              // Campo de monto
              TextFormField(
                controller: _montoController,
                decoration: InputDecoration(
                  labelText: 'Monto Total',
                  prefixIcon: Icon(Icons.attach_money),
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El monto es requerido';
                  }
                  final monto = double.tryParse(value);
                  if (monto == null || monto <= 0) {
                    return 'Ingrese un monto válido';
                  }
                  return null;
                },
              ),

              SizedBox(height: 16),

              // Campo de fecha
              TextFormField(
                controller: _fechaController,
                decoration: InputDecoration(
                  labelText: 'Fecha',
                  prefixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                readOnly: true,
                onTap: () => _selectDate(context),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La fecha es requerida';
                  }
                  return null;
                },
              ),

              SizedBox(height: 16),

              // Campo de estado
              DropdownButtonFormField<String>(
                value: _estado,
                decoration: InputDecoration(
                  labelText: 'Estado',
                  prefixIcon: Icon(Icons.info_outline),
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(value: 'pendiente', child: Text('Pendiente')),
                  DropdownMenuItem(value: 'pagada', child: Text('Pagada')),
                ],
                onChanged: (value) {
                  setState(() => _estado = value!);
                },
              ),

              SizedBox(height: 32),

              // Botones
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _guardarFactura,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(widget.factura == null ? 'Crear Factura' : 'Actualizar Factura'),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text('Cancelar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
