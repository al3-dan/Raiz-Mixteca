import 'package:flutter/material.dart';

import '../models/lote.dart';
import '../models/producto.dart';
import '../repositories/lote_repository.dart';
import '../repositories/producto_repository.dart';
import '../theme.dart';
import 'detalle_trazabilidad_page.dart';
import 'productos_admin_page.dart';

class ProductosPage extends StatefulWidget {
  final String consultaInicial;

  const ProductosPage({super.key, this.consultaInicial = ''});

  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  final _productoRepository = ProductoRepository();
  final _loteRepository = LoteRepository();
  final _buscador = TextEditingController();

  List<Producto> _productos = [];
  Map<int, List<Lote>> _lotesPorProducto = {};
  String _filtro = 'Todos';
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _buscador.text = widget.consultaInicial;
    _cargarDatos();
  }

  @override
  void dispose() {
    _buscador.dispose();
    super.dispose();
  }

  Future<void> _cargarDatos() async {
    final productos = await _productoRepository.obtenerTodos();
    final lotes = await _loteRepository.obtenerTodos();

    final agrupados = <int, List<Lote>>{};
    for (final lote in lotes) {
      agrupados.putIfAbsent(lote.productoId, () => []).add(lote);
    }

    if (!mounted) return;

    setState(() {
      _productos = productos;
      _lotesPorProducto = agrupados;
      _cargando = false;
    });
  }

  List<String> get _tipos {
    final tipos = <String>{'Todos'};
    for (final producto in _productos) {
      tipos.add(producto.tipo);
    }
    return tipos.toList();
  }

  List<Producto> get _productosFiltrados {
    final texto = _buscador.text.trim().toLowerCase();

    return _productos.where((producto) {
      final coincideTexto =
          texto.isEmpty ||
          producto.nombre.toLowerCase().contains(texto) ||
          producto.tipo.toLowerCase().contains(texto) ||
          (producto.descripcion ?? '').toLowerCase().contains(texto);
      final coincideTipo = _filtro == 'Todos' || producto.tipo == _filtro;
      return coincideTexto && coincideTipo;
    }).toList();
  }

  Future<void> _verTrazabilidad(Producto producto) async {
    final lotes = _lotesPorProducto[producto.id] ?? [];
    if (lotes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Este producto aún no tiene un lote registrado.'),
        ),
      );
      return;
    }

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            DetalleTrazabilidadPage(codigoLote: lotes.first.codigoLote),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = _productosFiltrados;

    return Scaffold(
      backgroundColor: AppColors.crema,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                        Icons.arrow_back,
                        color: AppColors.verdeOscuro,
                      ),
                    ),
                    const Expanded(child: BrandHeader()),
                    IconButton(
                      tooltip: 'Administrar productos',
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ProductosAdminPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add, color: AppColors.verdeOscuro),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SectionTitle(
                      title: 'Productos de la Mixteca',
                      subtitle:
                          'Conoce los productos registrados por nuestros productores.',
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _buscador,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'Buscar producto...',
                        prefixIcon: Icon(Icons.search, color: AppColors.verde),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _tipos.map((tipo) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(tipo),
                              selected: _filtro == tipo,
                              onSelected: (_) {
                                setState(() => _filtro = tipo);
                              },
                            ),
                          );
                        }).toList(),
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
            else if (filtrados.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.search_off, size: 54, color: AppColors.cafe),
                        SizedBox(height: 12),
                        Text(
                          'No encontramos productos con esa búsqueda.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _ProductoCard(
                        producto: filtrados[index],
                        onVerTrazabilidad: () =>
                            _verTrazabilidad(filtrados[index]),
                      ),
                    );
                  }, childCount: filtrados.length),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ProductoCard extends StatelessWidget {
  final Producto producto;
  final VoidCallback onVerTrazabilidad;

  const _ProductoCard({
    required this.producto,
    required this.onVerTrazabilidad,
  });

  @override
  Widget build(BuildContext context) {
    final esMiel = producto.tipo.toLowerCase().contains('miel');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 132,
            decoration: BoxDecoration(
              gradient: esMiel ? AppColors.miel : AppColors.mezcal,
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    esMiel ? Icons.local_dining : Icons.local_bar,
                    size: 64,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      producto.tipo,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.verdeOscuro,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.verdeOscuro,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  producto.descripcion ?? 'Sin descripción registrada.',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF5F6B61)),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FilledButton.tonalIcon(
                    onPressed: onVerTrazabilidad,
                    icon: const Icon(Icons.qr_code_2, size: 18),
                    label: const Text('Ver trazabilidad'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.verdeClaro,
                      foregroundColor: AppColors.verdeOscuro,
                      minimumSize: const Size(210, 44),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
