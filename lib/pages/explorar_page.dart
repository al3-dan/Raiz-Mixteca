import 'package:flutter/material.dart';

import '../theme.dart';

class ExplorarPage extends StatelessWidget {
  final VoidCallback onIrInicio;
  final VoidCallback onIrProductor;
  final VoidCallback onAbrirCatalogo;
  final VoidCallback onEscanearQr;

  const ExplorarPage({
    super.key,
    required this.onIrInicio,
    required this.onIrProductor,
    required this.onAbrirCatalogo,
    required this.onEscanearQr,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BrandHeader(subtitle: 'Consulta pública'),
            const SizedBox(height: 24),
            const SectionTitle(
              title: 'Explorar',
              subtitle: 'Productos de nuestra tierra',
            ),
            const SizedBox(height: 10),
            const Text(
              'Conoce los productos registrados y descubre la historia que hay detrás de cada uno.',
              style: TextStyle(fontSize: 15, color: Color(0xFF5F6B61)),
            ),
            const SizedBox(height: 24),
            _ExplorarCard(
              icon: Icons.inventory_2,
              color: AppColors.verde,
              titulo: 'Catálogo de productos',
              descripcion:
                  'Explora los productos registrados por nuestra comunidad.',
              accion: 'Ver productos',
              onTap: onAbrirCatalogo,
            ),
            const SizedBox(height: 14),
            _ExplorarCard(
              icon: Icons.qr_code_scanner,
              color: AppColors.cafe,
              titulo: 'Escanear un QR',
              descripcion:
                  'Consulta rápidamente la información asociada a un código.',
              accion: 'Escanear',
              onTap: onEscanearQr,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.verdeClaro,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lock_open, color: AppColors.verdeOscuro),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Aquí podrás consultar información pública de productos y trazabilidad sin necesidad de iniciar sesión.',
                      style: TextStyle(color: AppColors.verdeOscuro),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onIrInicio,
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
                    onPressed: onIrProductor,
                    icon: const Icon(Icons.person_outline),
                    label: const Text('Productor'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.verdeOscuro,
                      minimumSize: const Size.fromHeight(46),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ExplorarCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String titulo;
  final String descripcion;
  final String accion;
  final VoidCallback onTap;

  const _ExplorarCard({
    required this.icon,
    required this.color,
    required this.titulo,
    required this.descripcion,
    required this.accion,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 14),
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.verdeOscuro,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              descripcion,
              style: const TextStyle(color: Color(0xFF5F6B61)),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonal(
                onPressed: onTap,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.verdeClaro,
                  foregroundColor: AppColors.verdeOscuro,
                  minimumSize: const Size(160, 44),
                ),
                child: Text(accion),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
