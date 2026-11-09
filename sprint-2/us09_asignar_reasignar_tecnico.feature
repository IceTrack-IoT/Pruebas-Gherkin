# language: es
@US-09
Característica: Asignación y reasignación de un técnico a una solicitud
  Como propietario del negocio,
  quiero asignar o reasignar un técnico a una solicitud considerando su especialidad,
  para asegurar que el trabajo lo realice alguien competente.

  Escenario: Asignación inicial
    Dado que el propietario tiene una solicitud en estado "PENDING" sin técnico asignado
    Cuando consulta los técnicos disponibles, los filtra por especialidad y envía PUT a "/api/v1/service-requests/{id}/assign" con el técnico elegido
    Entonces la API responde 200 con el técnico asignado
    Y la solicitud permanece en "PENDING" a la espera de su aceptación
    Y el sistema registra el momento de la asignación

  Esquema del escenario: Reasignación
    Dado que una solicitud está en estado "<estado>" y su técnico no puede atenderla
    Cuando el propietario selecciona otro técnico disponible
    Entonces la asignación anterior se revoca y se notifica al técnico saliente
    Y la solicitud queda en "PENDING" con el nuevo técnico a la espera de su aceptación
    Y la reasignación se registra en el historial con su autor y momento

    Ejemplos:
      | estado                         |
      | PENDING con técnico asignado   |
      | ACCEPTED                       |

  Escenario: Notificación de la asignación
    Dado que un técnico fue asignado o reasignado a una solicitud
    Cuando se confirma la asignación
    Entonces el técnico recibe en la aplicación móvil una notificación con el equipo, la sede, la prioridad y la fecha de la orden

  Escenario: Técnico no elegible
    Dado que el técnico seleccionado no cumple las condiciones para atender el servicio
    Cuando el propietario intenta asignarlo
    Entonces la API responde 409 TECHNICIAN_NOT_ELIGIBLE
    Y la solicitud conserva su asignación anterior
