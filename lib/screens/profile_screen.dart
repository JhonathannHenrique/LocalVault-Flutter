import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/app_state.dart';
import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _tokenController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0A0E14) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Identidade & Segurança'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildHiveDetails(appState, theme, isDark),
            const SizedBox(height: 16),
            _buildTokenSection(appState, theme, isDark),
            const SizedBox(height: 32),
            _buildLgpdCard(appState, theme, isDark),
          ],
        ),
      ),
    );
  }

  Widget _buildHiveDetails(AppState appState, ThemeData theme, bool isDark) {
    final profile = appState.userProfile;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF151921) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blueGrey.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('PERFIL HIVE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: theme.colorScheme.primary, letterSpacing: 1)),
              TextButton.icon(
                onPressed: () => _showEditProfileDialog(context, appState, profile),
                icon: const Icon(Icons.edit_rounded, size: 14),
                label: const Text('EDITAR', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (profile != null) ...[
            _buildDataPoint('NOME COMPLETO', profile.name),
            _buildDataPoint('ENDEREÇO DE E-MAIL', profile.email),
            _buildDataPoint('DATA DE REGISTRO', DateFormat('dd/MM/yyyy').format(profile.registrationDate)),
            _buildDataPoint('SCORE DE ATIVIDADE', profile.score.toString()),
          ] else ...[
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text('Nenhum perfil localizado no banco local.', style: TextStyle(color: Colors.grey, fontSize: 13)),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDataPoint(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildTokenSection(AppState appState, ThemeData theme, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF151921) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blueGrey.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('ARMAZENAMENTO SEGURO', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey, letterSpacing: 1)),
          const SizedBox(height: 20),
          if (appState.authToken != null) ...[
            Container(
              padding: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueGrey.withOpacity(0.1)),
              ),
              child: SelectableText(
                appState.authToken!,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => appState.deleteToken(),
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
                child: const Text('DELETAR TOKEN', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ),
          ] else ...[
            TextField(
              controller: _tokenController,
              decoration: InputDecoration(
                hintText: 'Digite um token fictício...',
                labelText: 'TOKEN DE ACESSO',
                labelStyle: const TextStyle(fontSize: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (_tokenController.text.isNotEmpty) {
                    appState.saveToken(_tokenController.text);
                    _tokenController.clear();
                  }
                },
                child: const Text('CRIPTOGRAFAR E SALVAR'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildLgpdCard(AppState appState, ThemeData theme, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.02),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          const Text(
            'LGPD: CONTROLE DE DADOS',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey, fontSize: 12, letterSpacing: 1),
          ),
          const SizedBox(height: 12),
          const Text(
            'Para excluir permanentemente todos os registros deste dispositivo, utilize a opção abaixo.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _confirmDeletion(context, appState),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700],
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('SOLICITAR ESQUECIMENTO'),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, AppState appState, UserProfile? profile) {
    if (profile != null) {
      _nameController.text = profile.name;
      _emailController.text = profile.email;
    } else {
      _nameController.clear();
      _emailController.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 24,
          right: 24,
          top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Atualizar Perfil Loca', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Nome', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'E-mail', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                final newProfile = UserProfile(
                  name: _nameController.text,
                  email: _emailController.text,
                  registrationDate: profile?.registrationDate ?? DateTime.now(),
                  score: profile?.score ?? 0,
                );
                appState.saveProfile(newProfile);
                Navigator.pop(context);
              },
              child: const Text('CONFIRMAR ATUALIZAÇÃO'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _confirmDeletion(BuildContext context, AppState appState) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar Exclusão'),
        content: const Text('Esta ação removerá o perfil do Hive e o Token do Secure Storage.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('MANTER DADOS')),
          TextButton(
            onPressed: () {
              appState.deleteProfile();
              appState.deleteToken();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dados removidos.')));
            },
            child: const Text('EXCLUIR TUDO', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
