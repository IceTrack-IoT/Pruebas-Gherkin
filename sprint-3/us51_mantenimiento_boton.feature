# language: es
@US-51
Característica: Activación del modo mantenimiento con el botón del dispositivo
  Como técnico en campo,
  quiero activar y cerrar el modo mantenimiento con el botón físico del dispositivo,
  para intervenir en el equipo aun sin teléfono, sin cobertura y sin abrir la aplicación.

  Escenario: Activación con el botón
    Dado que el dispositivo tiene enlace con el gateway del local
    Y el equipo no tiene una ventana de mantenimiento activa
    Cuando el técnico mantiene pulsado el botón durante 3 segundos
    Y el dispositivo envía el evento con POST a "/edge/api/v1/button-events"
    Entonces el gateway responde 200 con feedback "ACTIVATED"
    Y abre una ventana de mantenimiento con origen "BUTTON" y vencimiento de 30 minutos
    Y el dispositivo enciende su LED de mantenimiento y emite dos pitidos
    Y las alertas del equipo quedan suspendidas

  Escenario: Atribución a una orden en curso
    Dado que se abrió una ventana de mantenimiento con el botón
    Y el equipo tiene una orden de servicio "IN_PROGRESS"
    Cuando la plataforma recibe el evento "MAINTENANCE_WINDOW_STARTED" en "/api/v1/telemetry/events"
    Entonces la API responde 201 "MAINTENANCE_WINDOW_OPENED"
    Y asocia la ventana al técnico de esa orden

  Escenario: Ventana sin orden asociada
    Dado que se abrió una ventana de mantenimiento con el botón
    Y el equipo no tiene una orden de servicio "IN_PROGRESS"
    Cuando la plataforma recibe el evento "MAINTENANCE_WINDOW_STARTED"
    Entonces marca la ventana como "sin orden asociada"
    Y notifica de inmediato al propietario

  Escenario: Fin con el botón
    Dado que el equipo tiene una ventana de mantenimiento activa con origen "BUTTON" o "APP"
    Cuando el técnico mantiene pulsado el botón durante 3 segundos
    Entonces el gateway responde 200 con feedback "DEACTIVATED"
    Y cierra la ventana y reanuda la evaluación normal
    Y el dispositivo emite un pitido
    Y su LED vuelve a mostrar el estado real

  Escenario: Botón sin enlace con el gateway
    Dado que el dispositivo no tiene enlace con el gateway del local
    Cuando el técnico mantiene pulsado el botón
    Entonces la pulsación no se aplica
    Y el dispositivo emite tres pitidos cortos

  Escenario: Límite de seguridad
    Dado que existe una ventana de mantenimiento con origen "BUTTON"
    Cuando la temperatura se aleja 5 °C o más del rango del equipo
    Entonces el gateway cierra la ventana con motivo "SAFETY_LIMIT"
    Y abre la excursión térmica de inmediato
    Y el dispositivo vuelve a señalizar la alarma
    Y se notifica al propietario

  Escenario: Tope de activaciones diarias
    Dado que el botón ya abrió 3 ventanas para el equipo en las últimas 24 horas
    Cuando el técnico intenta abrir una cuarta
    Entonces el gateway responde con feedback "REJECTED_DAILY_LIMIT"
    Y el dispositivo emite tres pitidos cortos
    Y se notifica al propietario del uso repetido

  Escenario: Evento repetido del botón
    Dado que el gateway ya procesó un evento del botón con un "eventUid"
    Cuando el dispositivo reenvía el mismo evento
    Entonces el gateway responde 200 con "idempotentReplay" en verdadero
    Y no abre ni cierra otra ventana
