import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/theme_provider.dart';

class ConfiguracionPage extends StatelessWidget {
  const ConfiguracionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    final theme = Theme.of(context);

    String temaActual;

    switch (themeProvider.themeMode) {
      case ThemeMode.light:
        temaActual = 'Claro';

        break;

      case ThemeMode.dark:
        temaActual = 'Oscuro';

        break;

      default:
        temaActual = 'Sistema';
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              _seccion(
                context,

                titulo: 'Apariencia',

                icono: Icons.palette_outlined,

                children: [
                  ListTile(
                    leading: const Icon(Icons.dark_mode_outlined),

                    title: const Text('Tema de la aplicación'),

                    subtitle: Text(temaActual),

                    trailing: const Icon(Icons.chevron_right),

                    onTap: () {
                      _mostrarSelectorTema(context, themeProvider);
                    },
                  ),
                ],
              ),

              _seccion(
                context,

                titulo: 'Idioma',

                icono: Icons.language_outlined,

                children: [
                  _opcion(
                    Icons.translate,

                    'Español',

                    'Idioma actual de la aplicación',
                  ),
                ],
              ),

              _seccion(
                context,

                titulo: 'Permisos',

                icono: Icons.security_outlined,

                children: [
                  _opcion(
                    Icons.camera_alt_outlined,

                    'Cámara',

                    'Permitir acceso para fotos',
                  ),

                  _opcion(
                    Icons.location_on_outlined,

                    'Ubicación',

                    'Permitir acceso a ubicación',
                  ),

                  _opcion(
                    Icons.notifications_outlined,

                    'Notificaciones',

                    'Gestionar permisos de avisos',
                  ),
                ],
              ),

              _seccion(
                context,

                titulo: 'Datos',

                icono: Icons.storage_outlined,

                children: [
                  _opcion(
                    Icons.cleaning_services_outlined,

                    'Limpiar caché',

                    'Eliminar archivos temporales',
                  ),
                ],
              ),

              _seccion(
                context,

                titulo: 'Ayuda',

                icono: Icons.help_outline,

                children: [
                  _opcion(
                    Icons.support_agent_outlined,

                    'Soporte',

                    'Contacta con el equipo NexusMeet',
                  ),
                ],
              ),

              _seccion(
                context,

                titulo: 'Acerca de NexusMeet',

                icono: Icons.info_outline,

                children: [
                  _opcion(Icons.apps_outlined, 'Versión', 'NexusMeet 1.0.0'),

                  _opcion(
                    Icons.code_outlined,

                    'Desarrollado por',

                    'Equipo NexusMeet',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _mostrarSelectorTema(BuildContext context, ThemeProvider provider) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,

      backgroundColor: theme.colorScheme.surface,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),

      builder: (_) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Padding(
                padding: const EdgeInsets.all(20),

                child: Text(
                  'Tema de la aplicación',

                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              RadioGroup<ThemeMode>(
                groupValue: provider.themeMode,

                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    provider.cambiarTema(value);

                    Navigator.pop(context);
                  }
                },

                child: Column(
                  children: [
                    RadioListTile<ThemeMode>(
                      value: ThemeMode.light,

                      title: const Text('Claro'),
                    ),

                    RadioListTile<ThemeMode>(
                      value: ThemeMode.dark,

                      title: const Text('Oscuro'),
                    ),

                    RadioListTile<ThemeMode>(
                      value: ThemeMode.system,

                      title: const Text('Sistema'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _opcion(IconData icono, String titulo, String subtitulo) {
    return ListTile(
      leading: Icon(icono),

      title: Text(titulo),

      subtitle: Text(subtitulo),

      trailing: const Icon(Icons.chevron_right),

      onTap: () {},
    );
  }

  Widget _seccion(
    BuildContext context, {

    required String titulo,

    required IconData icono,

    required List<Widget> children,
  }) {
    final theme = Theme.of(context);

    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 18),

      elevation: 0,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),

      child: Column(
        children: [
          ListTile(
            leading: Icon(icono, color: colors.primary),

            title: Text(
              titulo,

              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Divider(height: 1, color: colors.outlineVariant),

          ...children,
        ],
      ),
    );
  }
}
