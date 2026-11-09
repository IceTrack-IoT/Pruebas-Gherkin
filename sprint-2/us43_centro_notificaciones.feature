# language: es
@US-43
Característica: Centro de notificaciones
  Como usuario (propietario en la aplicación web o técnico en la aplicación móvil),
  quiero consultar mis notificaciones y marcarlas como leídas,
  para no perder eventos relevantes de mis equipos y servicios.

  Escenario: Listado con no leídas
    Dado que el usuario tiene notificaciones pendientes
    Cuando abre el centro de notificaciones y se envía GET a "/api/v1/notifications"
    Entonces la API responde 200 con un listado paginado
    Y visualiza cada notificación con su tipo, severidad y fecha
    Y un contador de no leídas obtenido de "/api/v1/notifications/unread-count"

  Escenario: Marcar como leída
    Dado que el usuario revisa una notificación
    Cuando la marca como leída con PUT a "/api/v1/notifications/{id}/read"
    Entonces la API responde 200
    Y el contador de no leídas se actualiza

  Escenario: Descartar una notificación
    Dado que el usuario revisa una notificación
    Cuando la descarta con PUT a "/api/v1/notifications/{id}/dismiss"
    Entonces la API responde 200
    Y la notificación descartada deja de listarse sin eliminarse del registro

  Escenario: Notificación de otro usuario
    Dado que la notificación pertenece a otro usuario
    Cuando se intenta marcarla como leída
    Entonces la API responde 404 NOT_FOUND
    Y la notificación no se modifica
