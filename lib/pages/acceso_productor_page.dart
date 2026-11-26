import 'package:flutter/material.dart';

import '../theme.dart';
import 'productores_page.dart';

class AccesoProductorPage extends StatefulWidget {
  final VoidCallback onIrInicio;
  final VoidCallback onIrExplorar;
  final VoidCallback onIngresar;

  const AccesoProductorPage({
    super.key,
    required this.onIrInicio,
    required this.onIrExplorar,
    required this.onIngresar,
  });

  @override
  State<AccesoProductorPage> createState() => _AccesoProductorPageState();
}

class _AccesoProductorPageState extends State<AccesoProductorPage> {
  final _formKey = GlobalKey<FormState>();
  final _usuario = TextEditingController();
  final _contrasena = TextEditingController();
  bool _ocultar = true;

  @override
  void dispose() {
    _usuario.dispose();
    _contrasena.dispose();
    super.dispose();
  }

  void _ingresar() {
    if (!_formKey.currentState!.validate()) return;
    widget.onIngresar();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const BrandHeader(subtitle: 'Espacio de gestión'),
              const SizedBox(height: 44),
              const Icon(Icons.agriculture, size: 68, color: AppColors.verde),
              const SizedBox(height: 20),
              const Text(
                'Acceso de productor',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                  color: AppColors.verdeOscuro,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Bienvenido',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              const Text(
                'Ingresa a tu espacio de productor.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF5F6B61)),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _usuario,
                decoration: const InputDecoration(
                  labelText: 'Usuario',
                  prefixIcon: Icon(Icons.person_outline, color: AppColors.verde),
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingresa tu usuario';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contrasena,
                obscureText: _ocultar,
                decoration: InputDecoration(
                  labelText: 'Contraseña',
                  prefixIcon: const Icon(
                    Icons.lock_outline,
                    color: AppColors.verde,
                  ),
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _ocultar = !_ocultar),
                    icon: Icon(
                      _ocultar ? Icons.visibility : Icons.visibility_off,
                      color: AppColors.cafe,
                    ),
                  ),
                ),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Ingresa tu contraseña';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _ingresar,
                child: const Text('Iniciar sesión'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ProductoresPage(),
                    ),
                  );
                },
                child: const Text('crear cuenta'),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton.icon(
                    onPressed: widget.onIrInicio,
                    icon: const Icon(Icons.home_outlined),
                    label: const Text('Inicio'),
                  ),
                  TextButton.icon(
                    onPressed: widget.onIrExplorar,
                    icon: const Icon(Icons.explore_outlined),
                    label: const Text('Explorar'),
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
