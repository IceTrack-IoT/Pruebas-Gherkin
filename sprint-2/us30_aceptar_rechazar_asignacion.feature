# language: es
@US-30
Característica: Recepción, aceptación y rechazo de una asignación de servicio
  Como técnico en campo,
  quiero recibir, aceptar o rechazar mis asignaciones desde la aplicación móvil,
  para organizar mis visitas sin depender de la plataforma web.

  Escenario: Recepción de la asignación
    Dado que el propietario asignó un servicio al técnico
    Cuando el técnico abre la aplicación móvil y se envía GET a "/api/v1/service-requests?assigned_to=me"
    Entonces la API responde 200
    Y visualiza la nueva orden, pendiente de su aceptación, con sede, equipo, fecha y prioridad

  Escenario: Aceptación de la orden
    Dado que el técnico visualiza una orden pendiente de aceptación asignada a él
    Cuando pulsa "Aceptar servicio" y se envía PUT a "/api/v1/service-requests/{id}/accept"
    Entonces la API responde 200 y el estado pasa a "ACCEPTED"
    Y el cambio es visible para el propietario en la aplicación web

  Escenario: Rechazo motivado de la asignación
    Dado que el técnico no puede atender una orden pendiente de aceptación asignada a él
    Cuando pulsa "Rechazar servicio" e ingresa el motivo
    Entonces la API responde 200 y la orden vuelve a "PENDING" sin técnico asignado
    Y el motivo queda registrado en el historial
    Y se notifica al propietario en la aplicación web para que la reasigne

  Escenario: Rechazo sin motivo
    Dado que el técnico pulsa "Rechazar servicio" sin ingresar el motivo
    Cuando se envía PUT a "/api/v1/service-requests/{id}/reject"
    Entonces la API responde 400 VALIDATION_ERROR indicando que el motivo es obligatorio
    Y la orden conserva su asignación

  Escenario: Orden de otro técnico
    Dado que la orden está asignada a otro técnico
    Cuando el técnico intenta aceptarla
    Entonces la API rechaza la operación
    Y el estado de la orden no cambia
