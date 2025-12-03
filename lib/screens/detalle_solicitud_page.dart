import 'package:flutter/material.dart';
import 'package:app_movil_registro/theme/app_theme.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class DetalleSolicitudPage extends StatelessWidget {
  final Map<String, dynamic> solicitud;

  const DetalleSolicitudPage({
    super.key,
    required this.solicitud,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de solicitud'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // --------- DATOS DE LA SOLICITUD ----------
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    solicitud['actividad'] as String,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('Alumno: ${solicitud['alumno']}'),
                  Text('No. control: ${solicitud['numControl']}'),
                  Text('Ámbito: ${solicitud['ambito']}'),
                  Text('Créditos: ${solicitud['creditos']}'),
                  Text('Periodo: ${solicitud['periodo']}'),
                  const SizedBox(height: 16),
                  const Text(
                    'Evidencia (demo)',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: const Text(
                      'En el sistema final aquí se mostraría la evidencia\n'
                      '(PDF, imagen, etc.) o un enlace para abrirla.',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --------- BOTONES APROBAR / RECHAZAR ----------
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: color,
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text('Actividad aprobada'),
                            content: Text(
                              'Se aprobaría la actividad:\n'
                              '${solicitud['actividad']}\n'
                              'del alumno: ${solicitud['alumno']}',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.check),
                      label: const Text('Aprobar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (_) => const AlertDialog(
                            title: Text('Actividad rechazada'),
                            content: Text(
                              'En el sistema real se solicitaría\n'
                              'un motivo de rechazo.',
                            ),
                          ),
                        );
                      },
                      icon: Icon(Icons.close, color: Colors.red.shade700),
                      label: const Text('Rechazar'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
