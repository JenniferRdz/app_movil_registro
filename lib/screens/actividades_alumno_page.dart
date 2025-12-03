import 'package:flutter/material.dart';
import 'package:app_movil_registro/mock/mock_data.dart';
import 'package:app_movil_registro/theme/app_theme.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class ActividadesAlumnoPage extends StatelessWidget {
  const ActividadesAlumnoPage({super.key});

  Color _bg(String estatus) {
    switch (estatus) {
      case 'Disponible':
        return AppColors.purple.withOpacity(0.12);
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
      case 'Disponible':
        return AppColors.purple;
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actividades complementarias'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: actividadesMock.length,
        itemBuilder: (_, i) {
          final act = actividadesMock[i];

          return AppCard(
            child: ListTile(
              title: Text(
                act['nombre'],
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ámbito: ${act['ambito']}'),
                    Text('Créditos: ${act['creditos']}'),
                    const SizedBox(height: 4),
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _bg(act['estatus']),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        act['estatus'],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _txt(act['estatus']),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(act['nombre']),
                    content: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _InfoRow(label: 'Ámbito', value: act['ambito']),
                          _InfoRow(
                              label: 'Créditos', value: act['creditos'].toString()),
                          _InfoRow(label: 'Periodo', value: act['periodo']),
                          _InfoRow(label: 'Lugar', value: act['lugar']),
                          const SizedBox(height: 10),

                          const Text(
                            'Descripción:',
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                          const SizedBox(height: 4),
                          Text(act['descripcion']),
                          const SizedBox(height: 10),

                          const Text(
                            'Requisitos:',
                            style: TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 15),
                          ),
                          const SizedBox(height: 4),
                          Text(act['requisitos']),
                          const SizedBox(height: 10),

                          _InfoRow(
                              label: 'Responsable', value: act['responsable']),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: RichText(
        text: TextSpan(
          style: DefaultTextStyle.of(context).style,
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
