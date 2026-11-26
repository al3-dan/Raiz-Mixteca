import 'dart:io';

import 'package:flutter/material.dart';

import '../models/fotografia.dart';
import '../models/lote.dart';
import '../models/productor.dart';
import '../models/proceso.dart';
import '../repositories/fotografia_repository.dart';
import '../repositories/lote_repository.dart';
import '../repositories/producto_repository.dart';
import '../repositories/productor_repository.dart';
import '../repositories/proceso_repository.dart';
import '../theme.dart';

class DetalleTrazabilidadPage extends StatefulWidget {
  final String codigoLote;

  const DetalleTrazabilidadPage({super.key, required this.codigoLote});

  @override
  State<DetalleTrazabilidadPage> createState() =>
      _DetalleTrazabilidadPageState();
}

class _DetalleTrazabilidadPageState extends State<DetalleTrazabilidadPage> {
  final _loteRepository = LoteRepository();
  final _productoRepository = ProductoRepository();
  final _productorRepository = ProductorRepository();
  final _procesoRepository = ProcesoRepository();
  final _fotografiaRepository = FotografiaRepository();

  Lote? _lote;
  Productor? _productor;
  Proceso? _proceso;
  List<Fotografia> _fotografias = [];
  bool _cargando = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargarInformacion();
  }

  Future<void> _cargarInformacion() async {
    try {
      final lote = await _loteRepository.obtenerPorCodigo(widget.codigoLote);

      if (lote == null) {
        if (!mounted) return;
        setState(() {
          _error = 'No se encontró el lote consultado.';
          _cargando = false;
        });
        return;
      }

      final producto = await _productoRepository.obtenerPorId(lote.productoId);
      Productor? productor;
      if (producto != null) {
        productor = await _productorRepository.obtenerPorId(
          producto.productorId,
        );
      }

      final proceso = await _procesoRepository.obtenerPorLote(lote.id!);
      final fotografias = await _fotografiaRepository.obtenerPorLote(lote.id!);

      if (!mounted) return;

      setState(() {
        _lote = lote;
        _productor = productor;
        _proceso = proceso;
        _fotografias = fotografias;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'No se pudo consultar la trazabilidad: $e';
        _cargando = false;
      });
    }
  }

  void _mostrarContacto() {
    final productor = _productor;
    final permitido = productor?.mostrarContacto == 1;

    final contacto = StringBuffer();
    if (permitido) {
      if (productor?.correo != null && productor!.correo!.isNotEmpty) {
        contacto.writeln('Correo: ${productor.correo}');
      }
      if (productor?.telefono != null && productor!.telefono!.isNotEmpty) {
        contacto.writeln('Teléfono: ${productor.telefono}');
      }
      if (contacto.isEmpty) {
        contacto.writeln('El productor no registró datos de contacto.');
      }
    } else {
      contacto.writeln(
        'El productor no ha habilitado su contacto público. Puedes solicitarlo desde la comunidad RaízMixteca.',
      );
    }

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Comunicarse con el productor'),
        content: Text(contacto.toString().trim()),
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
    return Scaffold(
      backgroundColor: AppColors.crema,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.verdeOscuro,
                      ),
                    ),
                    const BrandHeader(),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Detalle y trazabilidad',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w800,
                        color: AppColors.verdeOscuro,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _lote?.codigoLote ?? widget.codigoLote,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.cafe,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_cargando)
              const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              )
            else if (_error != null)
              SliverFillRemaining(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              )
            else ...[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _DatoCard(
                      titulo: 'Descripción del lote',
                      valor: _lote?.descripcion ?? 'Sin descripción.',
                    ),
                    const SizedBox(height: 14),
                    _DatoCard(
                      titulo: 'Proceso de producción',
                      valor: _proceso?.descripcion ?? 'Sin información.',
                    ),
                    const SizedBox(height: 14),
                    _DatoCard(
                      titulo: 'Etapas',
                      valor: _proceso?.etapas ?? 'Sin información.',
                    ),
                    const SizedBox(height: 14),
                    _DatoCard(
                      titulo: 'Observaciones',
                      valor: _proceso?.observaciones ?? 'Sin información.',
                    ),
                    const SizedBox(height: 14),
                    _EvidenciasCard(fotografias: _fotografias),
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text(
                              '¿Quieres conocer más sobre este producto?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: AppColors.verdeOscuro,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Envíale un mensaje al productor desde RaízMixteca.',
                              style: TextStyle(color: Color(0xFF5F6B61)),
                            ),
                            const SizedBox(height: 18),
                            FilledButton.icon(
                              onPressed: _mostrarContacto,
                              icon: const Icon(Icons.chat_bubble_outline),
                              label: const Text(
                                'Comunicarse con el productor',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          ],
        ),
      ),
    );
  }
}

class _DatoCard extends StatelessWidget {
  final String titulo;
  final String valor;

  const _DatoCard({required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.verdeOscuro,
              ),
            ),
            const SizedBox(height: 8),
            Text(valor, style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}

class _EvidenciasCard extends StatelessWidget {
  final List<Fotografia> fotografias;

  const _EvidenciasCard({required this.fotografias});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Evidencias fotográficas',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.verdeOscuro,
              ),
            ),
            const SizedBox(height: 12),
            if (fotografias.isEmpty)
              const Text(
                'Aún no hay evidencias fotográficas registradas.',
                style: TextStyle(color: Color(0xFF5F6B61)),
              )
            else
              SizedBox(
                height: 110,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: fotografias.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.file(
                        File(fotografias[index].ruta),
                        width: 150,
                        height: 110,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          width: 150,
                          height: 110,
                          color: AppColors.verdeClaro,
                          child: const Icon(
                            Icons.image_not_supported,
                            color: AppColors.verde,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
