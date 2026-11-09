# language: es
@US-06
Característica: Cancelación de una solicitud de servicio
  Como propietario del negocio,
  quiero cancelar una solicitud indicando el motivo,
  para cerrar correctamente las órdenes que no procederán.

  Esquema del escenario: Cancelación por el propietario
    Dado que una solicitud se encuentra en estado "<estado>" <tecnico>
    Cuando el propietario envía PUT a "/api/v1/service-requests/{id}/cancel" indicando el motivo
    Entonces la API responde 200 y la solicitud pasa a "CANCELED"
    Y el motivo queda registrado en el historial con su autor y momento
    Y <notificacion>

    Ejemplos:
      | estado   | tecnico               | notificacion                                       |
      | PENDING  | sin técnico asignado  | no se envía ninguna notificación a un técnico      |
      | PENDING  | con técnico asignado  | el técnico es notificado en la aplicación móvil    |
      | ACCEPTED | con técnico asignado  | el técnico es notificado en la aplicación móvil    |

  Escenario: Motivo obligatorio
    Dado que el propietario intenta cancelar una solicitud sin indicar el motivo
    Cuando confirma la cancelación
    Entonces la API responde 400 VALIDATION_ERROR solicitando el motivo
    Y la solicitud conserva su estado

  Esquema del escenario: Cancelación no permitida
    Dado que una solicitud se encuentra en estado "<estado>"
    Cuando se intenta cancelarla
    Entonces la API responde 409 INVALID_STATUS_TRANSITION
    Y se indica que una orden en ejecución, finalizada o ya cancelada no puede cancelarse
    Y la solicitud no cambia de estado

    Ejemplos:
      | estado      |
      | IN_PROGRESS |
      | COMPLETED   |
      | CANCELED    |
