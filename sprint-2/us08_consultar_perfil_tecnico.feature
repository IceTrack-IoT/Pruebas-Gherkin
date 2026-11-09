# language: es
@US-08
Característica: Consulta del perfil de un técnico
  Como propietario del negocio,
  quiero consultar el perfil de un técnico con su especialidad, historial de servicios y calificación promedio,
  para decidir a quién asignar una solicitud de servicio.

  Escenario: Perfil con evaluaciones
    Dado que el propietario selecciona un técnico desde la aplicación web
    Cuando envía GET a "/api/v1/profiles/technicians/{id}/public"
    Entonces la API responde 200
    Y visualiza su nombre, especialidad, certificación, historial de servicios atendidos y calificación promedio

  Escenario: Perfil sin evaluaciones
    Dado que el técnico aún no ha recibido evaluaciones, aunque tenga servicios atendidos
    Cuando se consulta su perfil
    Entonces la API responde 200 con los datos profesionales
    Y se indica que todavía no hay calificaciones disponibles
    Y no se muestra un promedio en cero

  Escenario: Técnico inexistente
    Dado que el identificador no corresponde a ningún técnico
    Cuando se consulta su perfil
    Entonces la API responde 404 NOT_FOUND
