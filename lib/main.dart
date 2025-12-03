import 'package:flutter/material.dart';

import 'package:app_movil_registro/theme/app_theme.dart';
import 'package:app_movil_registro/screens/login_page.dart';
import 'package:app_movil_registro/screens/home_alumno_page.dart';
import 'package:app_movil_registro/screens/actividades_alumno_page.dart';
import 'package:app_movil_registro/screens/historial_alumno_page.dart';
import 'package:app_movil_registro/screens/home_admin_page.dart';
import 'package:app_movil_registro/screens/detalle_solicitud_page.dart';
import 'package:app_movil_registro/screens/extraescolares_page.dart';
import 'package:app_movil_registro/screens/tutorias_page.dart';
import 'package:app_movil_registro/screens/proyecto_participacion_page.dart';


void main() {
  runApp(const CreditosApp());
}

class CreditosApp extends StatelessWidget {
  const CreditosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Créditos Complementarios',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(
              builder: (_) => const LoginPage(),
            );

          case '/homeAlumno':
            return MaterialPageRoute(
              builder: (_) => const HomeAlumnoPage(),
            );

          case '/actividadesAlumno':
            return MaterialPageRoute(
              builder: (_) => const ActividadesAlumnoPage(),
            );

          case '/historialAlumno':
            return MaterialPageRoute(
              builder: (_) => const HistorialAlumnoPage(),
            );

          case '/extraescolares':
            return MaterialPageRoute(
              builder: (_) => ExtraescolaresPage(),   
            );

          case '/tutorias':
            return MaterialPageRoute(
              builder: (_) => TutoriasPage(),         
            );

          case '/proyectoParticipacion':
            return MaterialPageRoute(
              builder: (_) => ProyectoParticipacionPage(), 
            );

          case '/homeAdmin':
            return MaterialPageRoute(
              builder: (_) => const HomeAdminPage(),
            );

          case '/detalleSolicitud':
            final data = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => DetalleSolicitudPage(
                solicitud: data,
              ),
            );

          default:
            return MaterialPageRoute(
              builder: (_) => const LoginPage(),
            );
        }
      },
    );
  }
}
