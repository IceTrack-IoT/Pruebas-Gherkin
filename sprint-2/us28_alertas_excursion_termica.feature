# language: es
@US-28
Característica: Alertas automáticas por excursión térmica sostenida
  Como sistema (nube),
  quiero abrir una alerta cuando un equipo reporte temperatura fuera de su rango configurado de forma sostenida,
  para advertir antes de que se comprometa el inventario.

  Esquema del escenario: Apertura de la alerta
    Dado que la temperatura de un equipo permanece <situacion> durante al menos 2 minutos continuos
    Cuando la plataforma procesa el evento de excursión recibido del borde
    Entonces abre una alerta de tipo "TEMPERATURE_EXCURSION" con severidad "CRITICAL"
    Y registra la lectura que la disparó

    Ejemplos:
      | situacion                        |
      | por encima de la máxima          |
      | por debajo de la mínima          |

  Escenario: Sin alertas duplicadas
    Dado que existe una alerta del equipo en estado "OPEN" o "ACKNOWLEDGED"
    Cuando llega un nuevo evento de excursión para el mismo equipo
    Entonces no se abre una segunda alerta

  Escenario: Equipo en modo mantenimiento
    Dado que el equipo está en modo mantenimiento
    Cuando la plataforma procesa un evento de excursión
    Entonces no se abre la alerta

  Escenario: Resolución de la alerta
    Dado que existe una alerta activa por excursión térmica
    Cuando la temperatura regresa dentro del rango con el margen de histéresis durante 2 minutos
    Entonces la alerta pasa a "RESOLVED"
    Y se registra su duración total y la temperatura máxima alcanzada
