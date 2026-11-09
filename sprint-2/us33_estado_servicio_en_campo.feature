# language: es
@US-33
Característica: Actualización del estado del servicio y consulta de telemetría en campo
  Como técnico en campo,
  quiero consultar el detalle del equipo y actualizar el estado de la orden,
  para mantener la trazabilidad durante el desplazamiento.

  Escenario: Consulta del equipo en campo
    Dado que el técnico aceptó una orden
    Cuando accede al detalle del equipo vinculado en la aplicación móvil
    Entonces visualiza la última telemetría de temperatura
    Y visualiza el historial de intervenciones previas del equipo

  Escenario: Inicio de la intervención
    Dado que el técnico llegó al sitio y la orden está en estado "ACCEPTED"
    Cuando pulsa "Iniciar intervención" y se envía PUT a "/api/v1/service-requests/{id}/start"
    Entonces la API responde 200 y la orden pasa a "IN_PROGRESS" con su fecha y hora de inicio
    Y el propietario observa el estado actualizado en la aplicación web
    Y la aplicación habilita las acciones de campo sobre el equipo (modo mantenimiento, silenciar el zumbador y probar la señalización)

  Escenario: Inicio de la intervención sin conexión
    Dado que el técnico llegó al sitio con una orden en estado "ACCEPTED" pero sin conexión
    Cuando pulsa "Iniciar intervención"
    Entonces la aplicación registra localmente el inicio con su fecha y hora
    Y muestra la orden como "IN_PROGRESS" pendiente de sincronizar
    Y al recuperar la conexión lo sincroniza antes que cualquier intervención pendiente de la misma orden, conservando la hora real de inicio

  Escenario: Inicio no permitido
    Dado que la orden no está en estado "ACCEPTED"
    Cuando se intenta iniciar la intervención
    Entonces la API responde 409 INVALID_STATUS_TRANSITION
    Y la orden no cambia de estado

  Escenario: Hora de inicio en el futuro
    Dado que el técnico envía una hora de inicio posterior al momento actual
    Cuando se procesa el inicio de la intervención
    Entonces la API responde 400 VALIDATION_ERROR
    Y la orden no cambia de estado
