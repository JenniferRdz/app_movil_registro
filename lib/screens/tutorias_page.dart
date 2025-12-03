import 'package:flutter/material.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class TutoriasPage extends StatelessWidget {
  const TutoriasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutorías'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Evidencias de tutorías',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'En esta sección el alumno podrá adjuntar evidencias relacionadas '
                    'con sus sesiones de tutoría: reportes, formatos firmados, '
                    'planes de trabajo, etc.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Subir evidencia de tutoría (demo)',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Campo de tutor
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Nombre del tutor',
                      hintText: 'Ej. Mtro. Juan Pérez',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Tipo de sesión
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Tipo de sesión',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Grupal', child: Text('Grupal')),
                      DropdownMenuItem(
                          value: 'Individual', child: Text('Individual')),
                    ],
                    onChanged: (_) {},
                  ),
                  const SizedBox(height: 12),

                  // Seleccionar archivo
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Aquí se abriría el selector de archivos (demo).',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.attach_file),
                          label: const Text('Seleccionar constancia'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Icon(Icons.description_outlined, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'reporte_tutoria.pdf',
                        style: TextStyle(fontSize: 13),
                      ),
                      SizedBox(width: 6),
                      Text(
                        '(archivo de ejemplo)',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'En el sistema real se enviaría el archivo al coordinador de tutorías.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.cloud_upload_outlined),
                      label: const Text('Enviar para revisión'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Historial de envíos (demo)',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.description),
                    title: Text('Formato tutoría grupal 1.pdf'),
                    subtitle: Text('Estatus: Aprobada'),
                    trailing: Icon(Icons.check_circle, color: Colors.green),
                  ),
                  Divider(height: 0),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.description),
                    title: Text('Seguimiento individual unidad 2.pdf'),
                    subtitle: Text('Estatus: En revisión'),
                    trailing:
                        Icon(Icons.hourglass_top, color: Colors.orange),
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
