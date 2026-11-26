import 'package:flutter/material.dart';

import 'database/database_helper.dart';
import 'pages/acceso_productor_page.dart';
import 'pages/explorar_page.dart';
import 'pages/panel_productor_page.dart';
import 'pages/productos_page.dart';
import 'pages/productores_page.dart';
import 'pages/qr_escanear_page.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseHelper.instance.database;

  runApp(const RaizMixtecaApp());
}

class RaizMixtecaApp extends StatelessWidget {
  const RaizMixtecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RaízMixteca',
      theme: construirTema(),
      home: const NavegacionPrincipal(),
    );
  }
}

class NavegacionPrincipal extends StatefulWidget {
  const NavegacionPrincipal({super.key});

  @override
  State<NavegacionPrincipal> createState() => _NavegacionPrincipalState();
}

class _NavegacionPrincipalState extends State<NavegacionPrincipal> {
  int _indice = 0;
  bool _sesionIniciada = false;

  void _irA(int indice) {
    setState(() => _indice = indice);
  }

  void _abrirProductos({String consulta = ''}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductosPage(consultaInicial: consulta),
      ),
    );
  }

  void _abrirQr() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const QrEscanearPage()),
    );
  }

  void _abrirComunidad() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ProductoresPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _indice,
        children: [
          InicioPage(
            onIrExplorar: () => _irA(1),
            onIrProductor: () => _irA(2),
            onVerProductos: _abrirProductos,
            onIrComunidad: _abrirComunidad,
          ),
          ExplorarPage(
            onIrInicio: () => _irA(0),
            onIrProductor: () => _irA(2),
            onAbrirCatalogo: _abrirProductos,
            onEscanearQr: _abrirQr,
          ),
          if (_sesionIniciada)
            PanelProductorPage(
              onIrInicio: () => _irA(0),
              onIrExplorar: () => _irA(1),
              onCerrarSesion: () {
                setState(() => _sesionIniciada = false);
              },
            )
          else
            AccesoProductorPage(
              onIrInicio: () => _irA(0),
              onIrExplorar: () => _irA(1),
              onIngresar: () {
                setState(() => _sesionIniciada = true);
              },
            ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: _irA,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Productor',
          ),
        ],
      ),
    );
  }
}

class InicioPage extends StatelessWidget {
  final VoidCallback onIrExplorar;
  final VoidCallback onIrProductor;
  final void Function({String consulta}) onVerProductos;
  final VoidCallback onIrComunidad;

  const InicioPage({
    super.key,
    required this.onIrExplorar,
    required this.onIrProductor,
    required this.onVerProductos,
    required this.onIrComunidad,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const BrandHeader(subtitle: 'Del origen a tus manos'),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: AppColors.hero,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Descubre la raíz',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'RAÍZMIXTECA',
                    style: TextStyle(
                      color: Color(0xFFF3D9A4),
                      fontSize: 14,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Del origen a tus manos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Registra, organiza y conoce los productos que nacen de nuestra tierra.',
                    style: TextStyle(color: Color(0xFFEAF0E8), fontSize: 15),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              textInputAction: TextInputAction.search,
              onSubmitted: (valor) => onVerProductos(consulta: valor.trim()),
              decoration: const InputDecoration(
                hintText: 'Buscar productos de la Mixteca...',
                prefixIcon: Icon(Icons.search, color: AppColors.verde),
                suffixIcon: Icon(Icons.tune, color: AppColors.cafe),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _AccesoRapido(
                  icon: Icons.inventory_2,
                  etiqueta: 'Productos',
                  onTap: () => onVerProductos(),
                ),
                const SizedBox(width: 10),
                _AccesoRapido(
                  icon: Icons.eco,
                  etiqueta: 'Origen',
                  onTap: onIrExplorar,
                ),
                const SizedBox(width: 10),
                _AccesoRapido(
                  icon: Icons.people,
                  etiqueta: 'Comunidad',
                  onTap: onIrComunidad,
                ),
              ],
            ),
            const SizedBox(height: 24),
            SectionTitle(
              title: 'RAIZ DE LA MIXTECA',
              subtitle: 'Tradición que se puede rastrear.',
            ),
            const SizedBox(height: 14),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.qr_code_2, color: AppColors.verde),
                        SizedBox(width: 10),
                        Text(
                          'Trazabilidad RaízMixteca',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Conoce el productor, el lote, el proceso y las evidencias detrás de cada producto.',
                      style: TextStyle(color: Color(0xFF5F6B61)),
                    ),
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: onIrExplorar,
                      child: const Text('Explorar'),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => onVerProductos(),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Ver productos'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.verdeOscuro,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Area del productor',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: AppColors.verdeOscuro,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Gestiona tus productos, lotes y códigos QR desde un solo lugar.',
                      style: TextStyle(color: Color(0xFF5F6B61)),
                    ),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton.tonalIcon(
                        onPressed: onIrProductor,
                        icon: const Icon(Icons.person),
                        label: const Text('Productor'),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.verdeClaro,
                          foregroundColor: AppColors.verdeOscuro,
                          minimumSize: const Size(180, 48),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccesoRapido extends StatelessWidget {
  final IconData icon;
  final String etiqueta;
  final VoidCallback onTap;

  const _AccesoRapido({
    required this.icon,
    required this.etiqueta,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE7E0D2)),
          ),
          child: Column(
            children: [
              Icon(icon, color: AppColors.verde, size: 26),
              const SizedBox(height: 6),
              Text(
                etiqueta,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
