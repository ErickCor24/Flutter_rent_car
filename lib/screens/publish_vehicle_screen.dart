import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/vehicle_provider.dart';
import '../models/vehicle.dart';

class PublishVehicleScreen extends StatefulWidget {
  const PublishVehicleScreen({super.key});

  @override
  State<PublishVehicleScreen> createState() => _PublishVehicleScreenState();
}

class _PublishVehicleScreenState extends State<PublishVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controladores de texto
  final _marcaController = TextEditingController();
  final _modeloController = TextEditingController();
  final _precioController = TextEditingController();
  final _capacidadController = TextEditingController();
  final _imagenUrlController = TextEditingController();
  
  // Variables de selección
  String _categoriaSeleccionada = 'economico';
  String _transmisionSeleccionada = 'Automática';
  String _combustibleSeleccionado = 'Gasolina';
  
  // Opciones
  final List<String> _categorias = ['economico', 'suv', 'lujo', 'deportivo'];
  final List<String> _transmisiones = ['Automática', 'Manual'];
  final List<String> _combustibles = [
    'Gasolina',
    'Diésel',
    'Híbrido',
    'Eléctrico',
    'Gasolina Premium'
  ];

  @override
  void dispose() {
    _marcaController.dispose();
    _modeloController.dispose();
    _precioController.dispose();
    _capacidadController.dispose();
    _imagenUrlController.dispose();
    super.dispose();
  }

  void _publicarVehiculo() {
    if (_formKey.currentState!.validate()) {
      final provider = Provider.of<VehicleProvider>(context, listen: false);
      
      // Crear nuevo vehículo
      final nuevoVehiculo = Vehicle(
        id: provider.generateVehicleId(),
        marca: _marcaController.text.trim(),
        modelo: _modeloController.text.trim(),
        precioPorDia: double.parse(_precioController.text.trim()),
        imagenUrl: _imagenUrlController.text.trim().isEmpty
            ? 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=800'
            : _imagenUrlController.text.trim(),
        estado: 'disponible',
        categoria: _categoriaSeleccionada,
        capacidad: int.parse(_capacidadController.text.trim()),
        transmision: _transmisionSeleccionada,
        combustible: _combustibleSeleccionado,
        isReserved: false,
      );

      // Agregar al provider
      provider.addVehicle(nuevoVehiculo);

      // Mostrar confirmación
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('¡Vehículo publicado exitosamente!'),
          backgroundColor: Colors.green,
        ),
      );

      // Regresar a la pantalla anterior
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Publicar Vehículo'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1A237E), Color(0xFF283593)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.directions_car,
                      color: Colors.white,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Nuevo Vehículo',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Completa la información del vehículo',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Marca
              _buildTextField(
                controller: _marcaController,
                label: 'Marca',
                hint: 'Ej: Toyota, Honda, Ford',
                icon: Icons.business,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa la marca';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Modelo
              _buildTextField(
                controller: _modeloController,
                label: 'Modelo',
                hint: 'Ej: Corolla 2024',
                icon: Icons.local_shipping,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa el modelo';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Precio por día
              _buildTextField(
                controller: _precioController,
                label: 'Precio por Día (\$)',
                hint: 'Ej: 45.00',
                icon: Icons.attach_money,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa el precio';
                  }
                  if (double.tryParse(value.trim()) == null) {
                    return 'Ingresa un precio válido';
                  }
                  if (double.parse(value.trim()) <= 0) {
                    return 'El precio debe ser mayor a 0';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Capacidad
              _buildTextField(
                controller: _capacidadController,
                label: 'Capacidad (pasajeros)',
                hint: 'Ej: 5',
                icon: Icons.people,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor ingresa la capacidad';
                  }
                  if (int.tryParse(value.trim()) == null) {
                    return 'Ingresa un número válido';
                  }
                  if (int.parse(value.trim()) <= 0 || int.parse(value.trim()) > 50) {
                    return 'La capacidad debe estar entre 1 y 50';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // URL de imagen (opcional)
              _buildTextField(
                controller: _imagenUrlController,
                label: 'URL de Imagen (opcional)',
                hint: 'https://example.com/imagen.jpg',
                icon: Icons.image,
                required: false,
              ),
              const SizedBox(height: 24),

              // Categoría (Dropdown)
              _buildDropdown(
                label: 'Categoría',
                value: _categoriaSeleccionada,
                items: _categorias,
                onChanged: (value) {
                  setState(() {
                    _categoriaSeleccionada = value!;
                  });
                },
                displayText: (item) =>
                    item[0].toUpperCase() + item.substring(1),
              ),
              const SizedBox(height: 24),

              // Tipo de Combustible (Dropdown)
              _buildDropdown(
                label: 'Tipo de Combustible',
                value: _combustibleSeleccionado,
                items: _combustibles,
                onChanged: (value) {
                  setState(() {
                    _combustibleSeleccionado = value!;
                  });
                },
              ),
              const SizedBox(height: 24),

              // Transmisión (Radio Buttons)
              _buildSection(
                title: 'Tipo de Transmisión',
                child: Column(
                  children: _transmisiones.map((transmision) {
                    return RadioListTile<String>(
                      title: Text(transmision),
                      value: transmision,
                      groupValue: _transmisionSeleccionada,
                      onChanged: (value) {
                        setState(() {
                          _transmisionSeleccionada = value!;
                        });
                      },
                      activeColor: const Color(0xFF1A237E),
                      contentPadding: EdgeInsets.zero,
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 32),

              // Botón Publicar
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _publicarVehiculo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.publish, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'Publicar Vehículo',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    bool required = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A237E),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: const Color(0xFF1A237E)),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF1A237E), width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          validator: required ? validator : null,
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
    String Function(String)? displayText,
  }) {
    return _buildSection(
      title: label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF1A237E)),
            items: items.map((item) {
              return DropdownMenuItem(
                value: item,
                child: Text(
                  displayText != null ? displayText(item) : item,
                  style: const TextStyle(fontSize: 16),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A237E),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: child,
        ),
      ],
    );
  }
}
