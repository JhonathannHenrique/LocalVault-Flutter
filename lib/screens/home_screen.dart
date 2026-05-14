import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'settings_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(context, theme, isDark),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildProfileSummary(theme, appState, isDark),
                  const SizedBox(height: 32),
                  Text(
                    'SEGURANÇA LOCAL',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: isDark ? Colors.white54 : Colors.blueGrey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildStatusRow(appState, theme, isDark),
                  const SizedBox(height: 32),
                  Text(
                    'GERENCIAMENTO',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: isDark ? Colors.white54 : Colors.blueGrey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildMenuCard(
                    context,
                    'Perfil do Usuário',
                    'Gerenciar dados criptografados no Hive',
                    Icons.account_balance_wallet_rounded,
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
                    isDark,
                  ),
                  const SizedBox(height: 12),
                  _buildMenuCard(
                    context,
                    'Preferências',
                    'Ajustes de sistema e persistência',
                    Icons.admin_panel_settings_rounded,
                    () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
                    isDark,
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, ThemeData theme, bool isDark) {
    return SliverAppBar(
      backgroundColor: theme.colorScheme.surface,
      elevation: 0,
      centerTitle: false,
      title: Row(
        children: [
          Icon(Icons.lock_person_rounded, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          const Text(
            'LocalVault',
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.5),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          icon: const Icon(Icons.tune_rounded),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildProfileSummary(ThemeData theme, AppState appState, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            appState.userProfile != null 
                ? 'Olá, ${appState.userProfile!.name}' 
                : 'Cofre Local Ativo',
            style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Seus dados estão protegidos neste dispositivo.',
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusRow(AppState appState, ThemeData theme, bool isDark) {
    return Row(
      children: [
        Expanded(
          child: _buildInfoBox(
            'Hive',
            appState.userProfile != null ? 'Auditado' : 'Vazio',
            appState.userProfile != null ? Icons.check_circle_rounded : Icons.info_outline_rounded,
            appState.userProfile != null ? Colors.green : Colors.blueGrey,
            isDark,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildInfoBox(
            'Token',
            appState.authToken != null ? 'Seguro' : 'Livre',
            appState.authToken != null ? Icons.verified_user_rounded : Icons.lock_open_rounded,
            appState.authToken != null ? Colors.amber[700]! : Colors.blueGrey,
            isDark,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoBox(String title, String sub, IconData icon, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF151921) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(sub, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, String sub, IconData icon, VoidCallback onTap, bool isDark) {
    return ListTile(
      onTap: onTap,
      tileColor: isDark ? const Color(0xFF151921) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.blueGrey.withOpacity(0.05)),
      ),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Theme.of(context).colorScheme.primary, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      subtitle: Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
    );
  }
}
