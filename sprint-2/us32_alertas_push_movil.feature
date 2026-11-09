# language: es
@US-32
Característica: Alertas push de anomalías térmicas en el móvil
  Como técnico en campo,
  quiero recibir en la aplicación móvil notificaciones push de alertas críticas,
  para acudir oportunamente a los equipos en riesgo.

  Escenario: Registro del dispositivo para recibir push
    Dado que el técnico inició sesión en la aplicación móvil
    Cuando la aplicación envía PUT a "/api/v1/notifications/device-tokens" con su token y su plataforma
    Entonces la API responde 204
    Y el dispositivo queda habilitado para recibir notificaciones push

  Escenario: Recepción de la alerta push
    Dado que se generó una alerta crítica sobre un equipo con una orden activa asignada al técnico
    Cuando el servicio de notificaciones procesa el evento
    Entonces el técnico recibe una notificación push con el equipo, la sede, la temperatura registrada y la severidad

  Escenario: Navegación contextual
    Dado que el técnico recibe la alerta push
    Cuando la selecciona
    Entonces la aplicación abre el detalle del equipo afectado
    Y muestra su telemetría reciente y la orden asignada sobre ese equipo

  Escenario: Cierre de sesión del técnico
    Dado que el técnico cierra sesión en la aplicación móvil
    Cuando la aplicación envía DELETE a "/api/v1/notifications/device-tokens" con su token
    Entonces la API responde 204
    Y el dispositivo deja de recibir notificaciones push
