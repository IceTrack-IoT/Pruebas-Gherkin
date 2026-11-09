# language: es
@US-10
Característica: Historial de intervenciones de un equipo
  Como propietario del negocio,
  quiero consultar todas las intervenciones realizadas sobre un equipo,
  para evaluar su confiabilidad y decidir sobre su reemplazo.

  Escenario: Historial completo
    Dado que un equipo tuvo servicios previos
    Cuando el propietario envía GET a "/api/v1/assets/equipments/{id}/interventions"
    Entonces la API responde 200
    Y visualiza cada intervención con su fecha, técnico, tipo de servicio, diagnóstico y duración

  Escenario: Equipo sin intervenciones
    Dado que un equipo nunca ha requerido servicio
    Cuando se consulta su historial
    Entonces la API responde 200 con una lista vacía
    Y el sistema muestra un estado vacío indicando que no registra intervenciones

  Escenario: Equipo ajeno
    Dado que el equipo no pertenece al propietario autenticado
    Cuando se consulta su historial
    Entonces la API responde 404 NOT_FOUND
