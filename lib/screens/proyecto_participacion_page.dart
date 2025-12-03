import 'package:flutter/material.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class ProyectoParticipacionPage extends StatelessWidget {
  const ProyectoParticipacionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proyecto / participación'),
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
                    'Evidencias de proyecto o participación',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Aquí se podrán subir evidencias de proyectos integradores, '
                    'participación en congresos, ponencias, estancias, servicio '
                    'social con valor en créditos, etc.',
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
                    'Subir evidencia de proyecto / participación (demo)',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Tipo
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Tipo de participación',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Proyecto integrador',
                          child: Text('Proyecto integrador')),
                      DropdownMenuItem(
                          value: 'Congreso / ponencia',
                          child: Text('Congreso / ponencia')),
                      DropdownMenuItem(
                          value: 'Estancia / práctica',
                          child: Text('Estancia / práctica')),
                    ],
                    onChanged: (_) {},
                  ),
                  const SizedBox(height: 12),

                  // Nombre del evento / proyecto
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Nombre del proyecto o evento',
                      hintText: 'Ej. Congreso Nacional de Ingeniería 2025',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Selección de archivo
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Selector de archivos deshabilitado (solo demo).',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.attach_file),
                          label: const Text('Seleccionar evidencia'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Icon(Icons.picture_as_pdf, size: 18),
                      SizedBox(width: 6),
                      Text(
                        'constancia_congreso.pdf',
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
                              'En el sistema final se registraría el envío para validación.',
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
                    leading: Icon(Icons.picture_as_pdf),
                    title: Text('Proyecto integrador 7mo semestre.pdf'),
                    subtitle: Text('Estatus: Aprobado · 4 créditos'),
                    trailing: Icon(Icons.check_circle, color: Colors.green),
                  ),
                  Divider(height: 0),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.picture_as_pdf),
                    title: Text('Ponencia Congreso Nacional.pdf'),
                    subtitle: Text('Estatus: En revisión · 3 créditos'),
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
