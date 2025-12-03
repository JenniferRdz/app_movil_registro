import 'package:flutter/material.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class ExtraescolaresPage extends StatelessWidget {
  const ExtraescolaresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Extraescolares'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Descripción
            const AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Evidencias de actividades extraescolares',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Aquí el alumno podrá subir constancias de deportes, cultura, arte, '
                    'clubes, representativos, etc.',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Formulario de subida 
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Subir nueva evidencia (demo)',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Tipo de actividad
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Tipo de actividad',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                          value: 'Deportiva', child: Text('Deportiva')),
                      DropdownMenuItem(
                          value: 'Cultural', child: Text('Cultural')),
                      DropdownMenuItem(
                          value: 'Artística', child: Text('Artística')),
                    ],
                    onChanged: (_) {},
                  ),
                  const SizedBox(height: 12),

                  // Nombre / descripción corta
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Nombre de la actividad',
                      hintText: 'Ej. Torneo de fútbol intertecnológicos',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Selección de archivo (solo interfaz)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'En la versión final aquí se abriría el selector de archivos.',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.attach_file),
                          label: const Text('Seleccionar archivo'),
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
                        'constancia_extraescolar.pdf',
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

                  // Botón enviar 
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'En la versión final se enviaría el archivo para revisión.',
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

            // Historial de envíos 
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
                    title: Text('Torneo de voleibol.pdf'),
                    subtitle: Text('Estatus: Aprobada · 2 créditos'),
                    trailing: Icon(Icons.check_circle, color: Colors.green),
                  ),
                  Divider(height: 0),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.picture_as_pdf),
                    title: Text('Club de danza.pdf'),
                    subtitle: Text('Estatus: En revisión · 1 crédito'),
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
