# language: es
@US-53
Característica: Registro de presencia junto al equipo con el sensor PIR
  Como sistema (gateway del local),
  quiero registrar con el sensor PIR del dispositivo IoT si hay presencia junto al equipo,
  para dar contexto a las aperturas de puerta y a las alertas sin identificar a las personas.

  Escenario: Presencia detectada
    Dado que el sensor PIR del dispositivo IoT detecta movimiento junto al equipo
    Cuando el dispositivo envía la lectura con "presence" en verdadero y "presenceAvailable" en verdadero
    Entonces el gateway registra la presencia con su instante de detección
    Y la incluye en la telemetría del equipo como "presence_detected"

  Escenario: Contexto de una apertura de puerta
    Dado que se abre una alerta "DOOR_OPEN"
    Cuando el sistema la registra
    Entonces indica si hubo presencia detectada durante la apertura
    Y el propietario distingue una puerta olvidada abierta sin nadie presente de un acceso en curso

  Escenario: Presencia sin identificar personas
    Dado que el sensor PIR detecta movimiento
    Cuando el sistema lo registra
    Entonces guarda únicamente el instante y el indicador de presencia
    Y no guarda imágenes ni identifica personas
    Y no genera alertas por sí misma

  Escenario: Sensor PIR sin respuesta
    Dado que el dispositivo IoT envía la lectura con "presenceAvailable" en falso
    Cuando el gateway procesa la lectura
    Entonces continúa con la temperatura y la puerta
    Y registra la presencia como no disponible
    Y no cuenta la ausencia de dato como ausencia de presencia
