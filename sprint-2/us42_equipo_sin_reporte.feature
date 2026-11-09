# language: es
@US-42
Característica: Detección de un equipo que dejó de reportar
  Como propietario del negocio,
  quiero enterarme cuando un equipo deja de enviar lecturas,
  para distinguir un sensor caído de un equipo que está operando correctamente.

  Escenario: Detección del silencio
    Dado que un equipo monitoreado tiene sincronización cada 60 segundos
    Cuando transcurren tres ventanas consecutivas sin recibir telemetría
    Entonces el sistema marca el dispositivo como "OFFLINE"
    Y abre una alerta de tipo "DEVICE_OFFLINE"
    Y notifica al propietario en la aplicación web

  Escenario: Equipo en modo mantenimiento
    Dado que el equipo está en modo mantenimiento
    Cuando transcurren tres ventanas consecutivas sin recibir telemetría
    Entonces no se abre la alerta de desconexión

  Escenario: Restablecimiento del reporte
    Dado que un dispositivo marcado "OFFLINE" vuelve a enviar telemetría
    Cuando la plataforma recibe la primera trama
    Entonces lo marca "ONLINE"
    Y resuelve la alerta de desconexión
    Y registra la duración de la interrupción
