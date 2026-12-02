import 'package:flutter/material.dart';

void main() => runApp(const VehiculosApp());

// Entidad inmutable: sus valores se validan al construirla.
@immutable
class Vehiculo {
  final String modelo;
  final String placa;
  final int anio;
  const Vehiculo({
    required this.modelo,
    required this.placa,
    required this.anio,
  }) : assert(modelo != ''),
       assert(placa != ''),
       assert(anio >= 1886 && anio <= 2100);

  String get descripcion => '$modelo · $anio';
}

class VehiculosApp extends StatelessWidget {
  const VehiculosApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Registro de vehículos',
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B60)),
      useMaterial3: true,
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: const RegistroPage(),
  );
}

class RegistroPage extends StatefulWidget {
  const RegistroPage({super.key});
  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final _form = GlobalKey<FormState>();
  final _modelo = TextEditingController();
  final _placa = TextEditingController();
  final _anio = TextEditingController();
  final List<Vehiculo> _vehiculos = [];

  @override
  void dispose() {
    _modelo.dispose();
    _placa.dispose();
    _anio.dispose();
    super.dispose();
  }

  void _registrar() {
    if (!_form.currentState!.validate()) return;
    final vehiculo = Vehiculo(
      modelo: _modelo.text.trim(),
      placa: _placa.text.trim().toUpperCase(),
      anio: int.parse(_anio.text.trim()),
    );
    setState(() => _vehiculos.add(vehiculo));
    _form.currentState!.reset();
    _modelo.clear();
    _placa.clear();
    _anio.clear();
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('${vehiculo.modelo} registrado')));
  }

  @override
  Widget build(BuildContext context) {
    // Resolución unificada de las dos versiones con cascada e interpolación.
    final versiones = StringBuffer()
      ..write('Versión A')
      ..write(' + ')
      ..write('Versión B con Cascada');
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de vehículos')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Icon(
                Icons.directions_car_filled_outlined,
                size: 52,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                'Tu parque vehicular',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              const Text(
                'Registra un vehículo y consulta sus datos en esta misma pantalla. Los registros se conservan durante la sesión.',
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _form,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Nuevo vehículo',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _modelo,
                          decoration: const InputDecoration(
                            labelText: 'Modelo',
                            hintText: 'Ej. Nissan Versa',
                          ),
                          textCapitalization: TextCapitalization.words,
                          validator: (v) => v == null || v.trim().isEmpty
                              ? 'Escribe el modelo'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _placa,
                          decoration: const InputDecoration(
                            labelText: 'Placa',
                            hintText: 'Ej. ABC-123',
                          ),
                          textCapitalization: TextCapitalization.characters,
                          validator: (v) {
                            final placa = (v ?? '').trim().toUpperCase();
                            if (placa.isEmpty) return 'Escribe la placa';
                            if (_vehiculos.any((auto) => auto.placa == placa)) {
                              return 'Esta placa ya está registrada';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _anio,
                          decoration: const InputDecoration(
                            labelText: 'Año',
                            hintText: 'Ej. 2026',
                          ),
                          keyboardType: TextInputType.number,
                          validator: (v) {
                            final anio = int.tryParse((v ?? '').trim());
                            return anio == null || anio < 1886 || anio > 2100
                                ? 'Introduce un año entre 1886 y 2100'
                                : null;
                          },
                        ),
                        const SizedBox(height: 20),
                        FilledButton.icon(
                          onPressed: _registrar,
                          icon: const Icon(Icons.add),
                          label: const Text('Registrar vehículo'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Vehículos registrados (${_vehiculos.length})',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              if (_vehiculos.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'Aún no hay vehículos. Agrega el primero con el formulario.',
                  ),
                ),
              for (final vehiculo in _vehiculos)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.directions_car),
                    title: Text(vehiculo.descripcion),
                    subtitle: Text('Placa: ${vehiculo.placa}'),
                    trailing: IconButton(
                      tooltip: 'Eliminar ${vehiculo.placa}',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () {
                        final index = _vehiculos.indexOf(vehiculo);
                        setState(() => _vehiculos.remove(vehiculo));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${vehiculo.placa} eliminado'),
                            action: SnackBarAction(
                              label: 'Deshacer',
                              onPressed: () {
                                setState(
                                  () => _vehiculos.insert(
                                    index.clamp(0, _vehiculos.length),
                                    vehiculo,
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                'Integración: $versiones',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
