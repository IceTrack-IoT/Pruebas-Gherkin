# language: es
@US-41
Característica: Gestión del ciclo de vida de una alerta
  Como propietario del negocio,
  quiero reconocer, resolver manualmente o descartar una alerta,
  para dejar constancia de que la atendí y mantener limpio mi panel.

  Escenario: Reconocimiento de la alerta
    Dado que existe una alerta abierta
    Cuando el propietario la reconoce y se envía PUT a "/api/v1/alerts/{id}/acknowledge"
    Entonces la API responde 200 y la alerta pasa a "ACKNOWLEDGED"
    Y registra quién la reconoció y cuándo
    Y deja de contarse entre las alertas sin atender

  Escenario: Descarte de una falsa alarma
    Dado que el propietario determina que la alerta no corresponde a una anomalía real, por ejemplo un ciclo de descarche
    Cuando la descarta indicando el motivo con PUT a "/api/v1/alerts/{id}/dismiss"
    Entonces la API responde 200 y la alerta pasa a "DISMISSED"
    Y el motivo queda registrado
    Y la alerta se excluye de los reportes de excursión

  Escenario: Descarte sin motivo
    Dado que el propietario intenta descartar una alerta sin indicar el motivo
    Cuando envía la solicitud
    Entonces la API responde 400 VALIDATION_ERROR
    Y la alerta conserva su estado

  Esquema del escenario: Resolución manual
    Dado que existe una alerta en estado "<estado>" cuya causa el propietario ya corrigió
    Cuando la marca como resuelta con PUT a "/api/v1/alerts/{id}/resolve"
    Entonces la API responde 200 y la alerta pasa a "RESOLVED"
    Y registra quién la resolvió y cuándo
    Y registra su duración total

    Ejemplos:
      | estado       |
      | OPEN         |
      | ACKNOWLEDGED |

  Esquema del escenario: Transición no permitida
    Dado que la alerta se encuentra en estado "<estado>"
    Cuando el propietario intenta reconocerla
    Entonces la API responde 409 CONFLICT
    Y la alerta no cambia de estado

    Ejemplos:
      | estado    |
      | RESOLVED  |
      | DISMISSED |
