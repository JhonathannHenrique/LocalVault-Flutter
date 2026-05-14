import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0A0E14) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Configurações'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            _buildGroup(
              'Interface',
              [
                _buildSwitchTile(
                  'Modo Escuro',
                  'Visualização noturna',
                  appState.isDarkMode,
                  Icons.dark_mode_rounded,
                  Colors.indigo,
                  (val) => appState.toggleDarkMode(val),
                ),
                _buildLanguageTile(appState, theme),
              ],
              isDark,
            ),
            const SizedBox(height: 20),
            _buildGroup(
              'Sistema',
              [
                _buildSwitchTile(
                  'Notificações',
                  'Alertas de proteção local',
                  appState.notificationsEnabled,
                  Icons.notifications_active_rounded,
                  Colors.blueGrey,
                  (val) => appState.toggleNotifications(val),
                ),
                _buildMigrationTile(appState, context, theme),
              ],
              isDark,
            ),
            const SizedBox(height: 40),
            Text(
              'LocalVault v2.0.1',
              style: TextStyle(color: Colors.grey.withOpacity(0.5), fontSize: 11),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildGroup(String title, List<Widget> children, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10, bottom: 8),
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey, letterSpacing: 1.2),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF151921) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blueGrey.withOpacity(0.05)),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(String title, String sub, bool val, IconData icon, Color color, Function(bool) onChanged) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(icon, color: color, size: 22),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      subtitle: Text(sub, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      trailing: Switch.adaptive(value: val, onChanged: onChanged),
    );
  }

  Widget _buildLanguageTile(AppState appState, ThemeData theme) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: const Icon(Icons.language_rounded, color: Colors.blueGrey, size: 22),
      title: const Text('Idioma', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      subtitle: const Text('Mudança de localização', style: TextStyle(fontSize: 11, color: Colors.grey)),
      trailing: DropdownButton<String>(
        value: appState.language,
        underline: const SizedBox(),
        items: const [
          DropdownMenuItem(value: 'pt', child: Text('PT', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
          DropdownMenuItem(value: 'en', child: Text('EN', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold))),
        ],
        onChanged: (val) {
          if (val != null) appState.setLanguage(val);
        },
      ),
    );
  }

  Widget _buildMigrationTile(AppState appState, BuildContext context, ThemeData theme) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(Icons.update_rounded, color: theme.colorScheme.primary, size: 22),
      title: const Text('Migração de Dados', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      subtitle: Text('Dados v${appState.dataVersion}.0', style: const TextStyle(fontSize: 11, color: Colors.grey)),
      trailing: appState.dataVersion < 2 
        ? TextButton(
            onPressed: () {
              appState.runMigration();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Migração Finalizada.'))
              );
            },
            child: const Text('ATUALIZAR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          )
        : const Icon(Icons.check_circle_rounded, color: Colors.green, size: 20),
    );
  }
}
