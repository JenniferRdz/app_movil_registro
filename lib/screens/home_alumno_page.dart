import 'package:flutter/material.dart';
import 'package:app_movil_registro/theme/app_theme.dart';
import 'package:app_movil_registro/widgets/app_card.dart';

class HomeAlumnoPage extends StatelessWidget {
  const HomeAlumnoPage({super.key});

  // Créditos de ejemplo
  final int creditosAcumulados = 2;
  final int creditosRequeridos = 5;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.primary;
    final restantes = creditosRequeridos - creditosAcumulados;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Créditos - Alumno'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () =>
                Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // --------- RESUMEN CRÉDITOS ----------
            AppCard(
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Icon(Icons.school, size: 28, color: color),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Resumen de créditos',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Acumulados: $creditosAcumulados / $creditosRequeridos',
                        ),
                        const SizedBox(height: 4),
                        Text(
                          restantes <= 0
                              ? '¡Requisito cumplido! 🎉'
                              : 'Te faltan $restantes créditos.',
                          style: TextStyle(
                            color: restantes <= 0
                                ? Colors.green
                                : Colors.orange[700],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 20),

            // --------- ACCIONES RÁPIDAS ----------
            const Text(
              'Acciones rápidas',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            // Ver actividades disponibles
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.list_alt_outlined),
                title: const Text('Ver actividades disponibles'),
                subtitle: const Text(
                    'Consulta las actividades por ámbito y créditos.'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.pushNamed(context, '/actividadesAlumno'),
              ),
            ),

            // Historial de actividades
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.history),
                title: const Text('Historial de actividades'),
                subtitle: const Text(
                    'Revisa qué actividades tienes aprobadas o en revisión.'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.pushNamed(context, '/historialAlumno'),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Subir documentos por tipo de actividad',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            // --------- EXTRAESCOLARES ----------
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.sports_esports_outlined),
                title: const Text('Extraescolares'),
                subtitle: const Text(
                    'Sube constancias de deportes, cultura, arte, etc.'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.pushNamed(context, '/extraescolares'),
              ),
            ),

            // --------- TUTORÍAS ----------
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.supervisor_account_outlined),
                title: const Text('Tutorías'),
                subtitle: const Text(
                    'Adjunta evidencias relacionadas con tus sesiones de tutoría.'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.pushNamed(context, '/tutorias'),
              ),
            ),

            // --------- PROYECTO / PARTICIPACIÓN ----------
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.assignment_turned_in_outlined),
                title: const Text('Proyecto / participación'),
                subtitle: const Text(
                    'Sube documentos de proyectos, congresos o participación especial.'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    Navigator.pushNamed(context, '/proyectoParticipacion'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
