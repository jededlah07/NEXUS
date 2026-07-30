import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../models/usuario_model.dart';

import 'app_drawer.dart';
import 'app_header.dart';

import '../../features/home/pages/home_page.dart';
import '../../features/explorar/pages/explorar_page.dart';
import '../../features/circulos/pages/circulos_page.dart';
import '../../features/notificaciones/pages/notificaciones_page.dart';
import '../../features/perfil/pages/perfil_page.dart';
import '../../features/configuracion/pages/configuracion_page.dart';
import '../../features/eventos/pages/eventos_generales_page.dart';
import '../../features/materiales/pages/materiales_generales_page.dart';
import '../../features/gastos/pages/gastos_generales_page.dart';

class MainPage extends StatefulWidget {
  final UsuarioModel usuario;

  const MainPage({super.key, required this.usuario});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final List<Widget> _pages;

  int _currentIndex = 0;
  int _paginaAnterior = 0;

  bool _desdeDrawer = false;

  DateTime? _ultimaSalida;

  final List<String> _titles = const [
    'NexusMeet', // 0
    'Explorar', // 1
    'Mis Círculos', // 2
    'Notificaciones', // 3
    'Perfil', // 4
    'Eventos', // 5
    'Materiales', // 6
    'Gastos', // 7
    'Configuración', // 8
  ];

  @override
  void initState() {
    super.initState();

    _pages = [
      HomePage(),
      const ExplorarPage(),
      const CirculosPage(),
      const NotificacionesPage(),
      PerfilPage(usuario: widget.usuario),
      const EventosGeneralesPage(),
      const MaterialesGeneralesPage(),
      const GastosGeneralesPage(),
      const ConfiguracionPage(),
    ];
  }

  void cambiarPagina(int index) {
    if (index < 0 || index >= _pages.length) {
      return;
    }

    Navigator.pop(context);

    setState(() {
      _paginaAnterior = _currentIndex;
      _currentIndex = index;
      _desdeDrawer = index > 4;
    });

    _ultimaSalida = null;
  }

  void _cambiarPaginaPrincipal(int index) {
    if (index < 0 || index > 4) {
      return;
    }

    setState(() {
      _paginaAnterior = _currentIndex;
      _currentIndex = index;
      _desdeDrawer = false;
    });

    _ultimaSalida = null;
  }

  void _abrirNotificaciones() {
    setState(() {
      _paginaAnterior = _currentIndex;
      _currentIndex = 3;
      _desdeDrawer = false;
    });

    _ultimaSalida = null;
  }

  void _volverAtras() {
    if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
      Navigator.pop(context);
      _ultimaSalida = null;
      return;
    }

    if (_desdeDrawer) {
      setState(() {
        _currentIndex = _paginaAnterior >= 0 && _paginaAnterior <= 4
            ? _paginaAnterior
            : 0;

        _desdeDrawer = false;
      });

      _ultimaSalida = null;
      return;
    }

    if (_currentIndex != 0) {
      setState(() {
        _currentIndex = 0;
        _desdeDrawer = false;
      });

      _ultimaSalida = null;
      return;
    }

    _salirAplicacion();
  }

  void _salirAplicacion() {
    final ahora = DateTime.now();

    final debeConfirmar =
        _ultimaSalida == null ||
        ahora.difference(_ultimaSalida!) > const Duration(seconds: 2);

    if (debeConfirmar) {
      _ultimaSalida = ahora;

      ScaffoldMessenger.of(context).clearSnackBars();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Presiona otra vez para salir'),
          duration: Duration(seconds: 2),
        ),
      );

      return;
    }

    _ultimaSalida = null;
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final mostrarNavegacion = _currentIndex >= 0 && _currentIndex <= 4;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _volverAtras();
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        drawer: AppDrawer(
          usuario: widget.usuario,
          paginaActual: _currentIndex,
          onCambiarPagina: cambiarPagina,
        ),
        appBar: AppHeader(
          title: _titles[_currentIndex],
          onMenuPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
          onNotificationsPressed: _abrirNotificaciones,
        ),
        body: IndexedStack(index: _currentIndex, children: _pages),
        bottomNavigationBar: mostrarNavegacion
            ? NavigationBar(
                selectedIndex: _currentIndex,
                onDestinationSelected: _cambiarPaginaPrincipal,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Inicio',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.search),
                    selectedIcon: Icon(Icons.search_rounded),
                    label: 'Explorar',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.groups_outlined),
                    selectedIcon: Icon(Icons.groups),
                    label: 'Círculos',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.notifications_outlined),
                    selectedIcon: Icon(Icons.notifications),
                    label: 'Avisos',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Perfil',
                  ),
                ],
              )
            : null,
      ),
    );
  }
}
