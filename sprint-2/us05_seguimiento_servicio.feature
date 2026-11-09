# language: es
@US-05
Característica: Seguimiento del progreso de un servicio
  Como propietario del negocio,
  quiero seguir el avance de una solicitud con su historial de estados,
  para saber en qué etapa se encuentra.

  Escenario: Estado actual e historial
    Dado que el propietario tiene una solicitud registrada
    Cuando envía GET a "/api/v1/service-requests/{id}"
    Entonces la API responde 200 con el estado actual
    Y la respuesta incluye la secuencia de transiciones previas con sus fechas, responsables y motivos cuando aplique (rechazo del técnico, reasignación o cancelación)
    Y incluye las ventanas de modo mantenimiento con su origen, su técnico cuando se conoce y su vencimiento

  Escenario: Reflejo de un cambio de estado
    Dado que una solicitud está en curso
    Cuando el técnico actualiza su estado desde la aplicación móvil
    Entonces el nuevo estado queda visible para el propietario en la aplicación web

  Escenario: Solicitud ajena o inexistente
    Dado que el identificador no corresponde a una solicitud del propietario autenticado
    Cuando realiza la consulta
    Entonces la API responde 404 NOT_FOUND
