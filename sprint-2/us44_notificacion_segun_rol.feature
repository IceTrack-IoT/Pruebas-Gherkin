# language: es
@US-44
Característica: Notificación correcta según el rol
  Como usuario (propietario en la aplicación web o técnico en la aplicación móvil),
  quiero recibir únicamente las notificaciones que me corresponden según mi relación con el equipo o la orden,
  para no recibir avisos irrelevantes.

  Escenario: Alerta térmica crítica
    Dado que se abre una alerta crítica sobre un equipo
    Cuando el sistema procesa el evento
    Entonces notifica al propietario del equipo
    Y notifica a los técnicos con una orden activa sobre ese equipo (asignada y aún no finalizada: pendiente de aceptación, "ACCEPTED" o "IN_PROGRESS")
    Y a nadie más

  Escenario: Cambio de estado de una orden
    Dado que una solicitud cambia de estado
    Cuando el sistema procesa el evento
    Entonces notifica al propietario solicitante y al técnico asignado
    Y lo hace en el idioma configurado por cada destinatario

  Escenario: Modo mantenimiento
    Dado que se activa o se desactiva el modo mantenimiento de un equipo, desde la aplicación o con el botón del dispositivo
    Cuando el sistema procesa el evento
    Entonces notifica al propietario del equipo en el idioma configurado
    Y la notificación incluye el origen (aplicación o botón), el técnico y la orden cuando se conocen, y la hora de inicio o fin de la ventana

  Escenario: Ventana de mantenimiento sin orden asociada
    Dado que se abrió el modo mantenimiento con el botón del dispositivo sin una orden en curso
    Cuando el sistema procesa el evento
    Entonces la notificación advierte que es una ventana sin orden asociada
