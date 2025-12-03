import 'package:flutter/material.dart';
import 'package:app_movil_registro/mock/mock_data.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class HomeAdminPage extends StatelessWidget {
  const HomeAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Créditos - Administrador'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pendientesMock.length,
        itemBuilder: (_, i) {
          final p = pendientesMock[i];

          return AppCard(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              title: Text(
                p['actividad'] as String,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                '${p['alumno']} · ${p['creditos']} créditos',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/detalleSolicitud',
                  arguments: p,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
