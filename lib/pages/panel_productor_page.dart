import 'package:flutter/material.dart';

import '../models/productor.dart';
import '../repositories/productor_repository.dart';
import '../theme.dart';
import 'lotes_page.dart';
import 'productores_page.dart';
import 'productos_admin_page.dart';

class PanelProductorPage extends StatefulWidget {
  final VoidCallback onIrInicio;
  final VoidCallback onIrExplorar;
  final VoidCallback onCerrarSesion;

  const PanelProductorPage({
    super.key,
    required this.onIrInicio,
    required this.onIrExplorar,
    required this.onCerrarSesion,
  });

  @override
  State<PanelProductorPage> createState() => _PanelProductorPageState();
}

class _PanelProductorPageState extends State<PanelProductorPage> {
  final _productorRepository = ProductorRepository();
  Productor? _productor;

  @override
  void initState() {
    super.initState();
    _cargarProductor();
  }

  Future<void> _cargarProductor() async {
    final productores = await _productorRepository.obtenerTodos();
    if (!mounted || productores.isEmpty) return;
    setState(() => _productor = productores.first);
  }

  void _abrir(Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  void _mostrarMensajes() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Mensajes'),
        content: const Text(
          'Aquí podrás comunicarte con los productores de la comunidad RaízMixteca.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nombre = _productor == null
        ? 'Felix'
        : _productor!.nombre;
    final apellidos = _productor?.apellidos ?? 'García';
    final ubicacion = _productor == null
        ? 'Tlaxiaco, Tlaxiaco'
        : '${_productor!.comunidad}, ${_productor!.municipio}';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const BrandHeader(subtitle: 'Panel del productor'),
            const SizedBox(height: 24),
            Text(
              'Hola, $nombre',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.verdeOscuro,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Administra tu presencia en RaízMixteca.',
              style: TextStyle(color: Color(0xFF5F6B61)),
            ),
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.verdeClaro,
                      child: Icon(Icons.person, color: AppColors.verdeOscuro),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$nombre $apellidos',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ubicacion,
                            style: const TextStyle(color: Color(0xFF5F6B61)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Administración',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.verdeOscuro,
              ),
            ),
            const SizedBox(height: 12),
            _MenuCard(
              icon: Icons.inventory_2,
              titulo: 'Mis productos',
              subtitulo: 'Catálogo y productos',
              onTap: () => _abrir(const ProductosAdminPage()),
            ),
            const SizedBox(height: 12),
            _MenuCard(
              icon: Icons.qr_code_2,
              titulo: 'Mis lotes',
              subtitulo: 'Trazabilidad y QR',
              onTap: () => _abrir(const LotesPage()),
            ),
            const SizedBox(height: 12),
            _MenuCard(
              icon: Icons.person_outline,
              titulo: 'Mi perfil',
              subtitulo: 'Datos y privacidad',
              onTap: () => _abrir(const ProductoresPage()),
            ),
            const SizedBox(height: 12),
            _MenuCard(
              icon: Icons.people_outline,
              titulo: 'Comunidad',
              subtitulo: 'Conoce productores',
              onTap: () => _abrir(const ProductoresPage()),
            ),
            const SizedBox(height: 12),
            _MenuCard(
              icon: Icons.chat_bubble_outline,
              titulo: 'Mensajes',
              subtitulo: 'Comunicate con productores',
              onTap: _mostrarMensajes,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: widget.onIrInicio,
                    icon: const Icon(Icons.home_outlined),
                    label: const Text('Inicio'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.verdeOscuro,
                      minimumSize: const Size.fromHeight(46),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: widget.onIrExplorar,
                    icon: const Icon(Icons.explore_outlined),
                    label: const Text('Explorar'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.verdeOscuro,
                      minimumSize: const Size.fromHeight(46),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: widget.onCerrarSesion,
              child: const Text('Cerrar sesión'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  const _MenuCard({
    required this.icon,
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.verdeClaro,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.verdeOscuro),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(subtitulo),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.cafe,
        ),
        onTap: onTap,
      ),
    );
  }
}
