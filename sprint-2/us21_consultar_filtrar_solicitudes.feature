# language: es
@US-21
Característica: Consulta y filtrado de las solicitudes de servicio
  Como propietario del negocio,
  quiero consultar y filtrar todas mis solicitudes con sus datos,
  para organizar la atención de mi operación.

  Escenario: Listado de solicitudes
    Dado que existen solicitudes registradas
    Cuando el propietario accede al módulo Services y se envía GET a "/api/v1/service-requests"
    Entonces la API responde 200 con un listado paginado
    Y visualiza número de orden, fecha, equipo, sede, técnico asignado (o "Sin asignar"), tipo, prioridad y estado

  Esquema del escenario: Filtrado por estado
    Dado que el propietario quiere enfocarse en las solicitudes con estado "<estado>"
    Cuando envía GET a "/api/v1/service-requests?status=<estado>"
    Entonces la API responde 200
    Y el listado muestra únicamente las solicitudes que coinciden

    Ejemplos:
      | estado      |
      | PENDING     |
      | ACCEPTED    |
      | IN_PROGRESS |
      | COMPLETED   |
      | CANCELED    |

  Escenario: Filtro inválido
    Dado que el propietario envía un valor de estado que no existe
    Cuando se procesa la consulta
    Entonces la API responde 400 VALIDATION_ERROR
