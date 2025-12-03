// ACTIVIDADES DISPONIBLES PARA ALUMNO
final List<Map<String, dynamic>> actividadesMock = [
  {
    'nombre': 'Club de tocho bandera',
    'ambito': 'Deportivo',
    'creditos': 2,
    'estatus': 'Disponible',
    'descripcion':
        'Entrenamientos de tocho bandera representando al TecNM en torneos internos y externos.',
    'responsable': 'Mtro. Carlos Ramírez',
    'periodo': 'Ago–Dic 2025',
    'lugar': 'Cancha de usos múltiples',
    'requisitos':
        'Asistencia mínima del 80% a entrenamientos y participación en al menos 1 torneo oficial.',
  },
  {
    'nombre': 'Participación en Evento Deportivo',
    'ambito': 'Deportivo',
    'creditos': 1,
    'estatus': 'En revisión',
    'descripcion':
        'Participación como competidor en eventos deportivos institucionales o intertecnológicos.',
    'responsable': 'Coordinación de Actividades Extraescolares',
    'periodo': 'Según convocatoria',
    'lugar': 'Sede del evento',
    'requisitos':
        'Registro en convocatoria, participación comprobable y constancia firmada por el organizador.',
  },
  {
    'nombre': 'Servicio social',
    'ambito': 'Social',
    'creditos': 2,
    'estatus': 'Aprobada',
    'descripcion':
        'Apoyo en actividades de servicio social con impacto en la comunidad o la institución.',
    'responsable': 'Departamento de Servicio Social',
    'periodo': 'Ene–Jun 2025',
    'lugar': 'Dependencia asignada',
    'requisitos':
        'Cumplir con el número de horas asignadas y entregar reporte final validado.',
  },
];


/// Historial de actividades del alumno
final List<Map<String, dynamic>> historialMock = [
  {
    'nombre': 'Semana de Ingeniería',
    'ambito': 'Académico',
    'creditos': 2,
    'estatus': 'Aprobada',
    'periodo': 'Ago-Dic 2024',
  },
  {
    'nombre': 'Evento deportivo intertecnológicos',
    'ambito': 'Deportivo',
    'creditos': 1,
    'estatus': 'Aprobada',
    'periodo': 'Ene-Jun 2024',
  },
  {
    'nombre': 'Innovatec',
    'ambito': 'Académico',
    'creditos': 3,
    'estatus': 'En revisión',
    'periodo': 'Ago-Dic 2025',
  },
];

/// Solicitudes pendientes para el admin
final List<Map<String, dynamic>> pendientesMock = [
  {
    'alumno': 'Juan Pérez',
    'numControl': '22123456',
    'actividad': 'Congreso Nacional de Ingeniería',
    'creditos': 3,
    'estatus': 'En revisión',
    'ambito': 'Académico',
    'periodo': 'Ago-Dic 2025',
  },
  {
    'alumno': 'María López',
    'numControl': '22111222',
    'actividad': 'Servicio comunitario',
    'creditos': 2,
    'estatus': 'En revisión',
    'ambito': 'Social',
    'periodo': 'Ago-Dic 2025',
  },
];
