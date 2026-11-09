# language: es
@US-12
Característica: Evaluación de un servicio completado
  Como propietario del negocio,
  quiero evaluar un servicio finalizado en varias dimensiones,
  para dejar retroalimentación útil sobre el trabajo recibido.

  Escenario: Envío de la evaluación
    Dado que una solicitud se encuentra en estado "COMPLETED" y aún no fue evaluada
    Cuando el propietario envía POST a "/api/v1/reviews" calificando comunicación, eficacia y desempeño de 1 a 5 con un comentario
    Entonces la API responde 201
    Y la evaluación queda asociada a la solicitud y al técnico
    Y se fija un plazo de edición de 48 horas

  Escenario: Modificación dentro del plazo
    Dado que el propietario evaluó el servicio hace menos de 48 horas
    Cuando envía PUT a "/api/v1/reviews/{id}" con la nueva calificación
    Entonces la API responde 200
    Y la nueva calificación reemplaza a la anterior

  Escenario: Edición fuera de plazo
    Dado que transcurrieron más de 48 horas desde la evaluación
    Cuando envía PUT a "/api/v1/reviews/{id}"
    Entonces la API responde 409 con el mensaje "Review edit window expired"
    Y la evaluación no se modifica

  Esquema del escenario: Evaluación no permitida
    Dado que la solicitud <situacion>
    Cuando el propietario intenta evaluarla
    Entonces la API responde 409 REVIEW_NOT_ALLOWED indicando el motivo
    Y no se registra la evaluación

    Ejemplos:
      | situacion                           |
      | no está en estado "COMPLETED"       |
      | ya fue evaluada                     |

  Esquema del escenario: Calificación inválida
    Dado que el propietario envía la dimensión "<dimension>" con el valor "<valor>"
    Cuando intenta enviar la evaluación
    Entonces la API responde 400 VALIDATION_ERROR indicando el campo y el rango permitido de 1 a 5
    Y no se registra la evaluación

    Ejemplos:
      | dimension     | valor         |
      | comunicación  | sin calificar |
      | eficacia      | 0             |
      | desempeño     | 6             |
