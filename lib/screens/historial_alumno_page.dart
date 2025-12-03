import 'package:flutter/material.dart';
import 'package:app_movil_registro/mock/mock_data.dart';
import 'package:app_movil_registro/theme/app_theme.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class HistorialAlumnoPage extends StatelessWidget {
  const HistorialAlumnoPage({super.key});

  Color _bg(String estatus) {
    switch (estatus) {
      case 'Aprobada':
        return Colors.green.withOpacity(0.12);
      case 'En revisión':
        return Colors.orange.withOpacity(0.12);
      default:
        return Colors.grey.withOpacity(0.12);
    }
  }

  Color _txt(String estatus) {
    switch (estatus) {
      case 'Aprobada':
        return Colors.green;
      case 'En revisión':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = AppColors.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Historial de actividades'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: historialMock.length,
        itemBuilder: (_, i) {
          final item = historialMock[i];
          final estatus = item['estatus'] as String;

          return AppCard(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
              title: Text(
                item['nombre'] as String,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ámbito: ${item['ambito']}'),
                    Text('Créditos: ${item['creditos']}'),
                    Text('Periodo: ${item['periodo']}'),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _bg(estatus),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        estatus,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _txt(estatus),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              trailing: Icon(Icons.check_circle_outline, color: color),
            ),
          );
        },
      ),
    );
  }
}
