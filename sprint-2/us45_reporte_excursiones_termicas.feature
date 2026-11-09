# language: es
@US-45
Característica: Reporte de excursiones térmicas con indicadores de cadena de frío
  Como propietario del negocio,
  quiero solicitar un reporte que cuantifique las excursiones térmicas de un equipo en un periodo,
  para sustentar ante terceros que mi cadena de frío se mantuvo bajo control.

  Escenario: Solicitud del reporte
    Dado que el propietario solicita el reporte de excursión térmica de un equipo para un rango de fechas
    Cuando envía POST a "/api/v1/reports" con el tipo "TEMPERATURE_EXCURSION"
    Entonces la API responde 202
    Y el reporte queda en estado "PENDING" a la espera de su generación

  Escenario: Cálculo de indicadores
    Dado que el propietario solicitó el reporte de excursión térmica de un equipo para un rango de fechas
    Cuando el sistema procesa la telemetría de ese periodo
    Entonces calcula la Temperatura Cinética Media (ponderación de Arrhenius)
    Y calcula los grados-minuto de excursión
    Y calcula el porcentaje de tiempo en rango
    Y calcula la desviación estándar de temperatura
    Y excluye las ventanas de modo mantenimiento

  Escenario: Descarga del reporte
    Dado que el reporte finalizó su generación
    Cuando el propietario envía GET a "/api/v1/reports/{id}"
    Entonces la API responde 200 con el estado "COMPLETED"
    Y la respuesta incluye la dirección de descarga

  Escenario: Periodo sin datos suficientes
    Dado que el rango solicitado no contiene lecturas
    Cuando se procesa la solicitud
    Entonces el reporte finaliza en estado "FAILED"
    Y se indica que no hay telemetría suficiente para el periodo

  Escenario: Sede o equipo ajeno
    Dado que la sede o el equipo del filtro no pertenece al propietario
    Cuando envía POST a "/api/v1/reports"
    Entonces la API responde 404 NOT_FOUND
    Y no se crea ningún reporte

  Escenario: Reporte inexistente
    Dado que el identificador no corresponde a un reporte del propietario
    Cuando envía GET a "/api/v1/reports/{id}"
    Entonces la API responde 404 REPORT_NOT_FOUND
